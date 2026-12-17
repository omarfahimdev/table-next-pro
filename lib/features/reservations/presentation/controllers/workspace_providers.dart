import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../floor_plan/domain/entities/floor_element.dart';
import '../../../floor_plan/presentation/controllers/floor_providers.dart';
import '../../data/repositories/reservation_repository_impl.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/entities/reservation_log.dart';
import '../../domain/services/table_slots.dart';
import 'reservation_providers.dart';

/// Id of the reservation highlighted in the workspace, or null.
///
/// A booking belongs to one day, so changing the day clears the selection.
class SelectedReservationId extends Notifier<String?> {
  @override
  String? build() {
    ref.listen(selectedReservationDateProvider, (_, _) => state = null);
    return null;
  }

  void select(String? id) => state = id;

  void clear() => state = null;
}

final selectedReservationIdProvider =
    NotifierProvider<SelectedReservationId, String?>(SelectedReservationId.new);

/// The selected reservation, resolved from the live list of the chosen day so
/// it updates (status, tables) the moment the booking changes.
final selectedReservationProvider = Provider<Reservation?>((ref) {
  final id = ref.watch(selectedReservationIdProvider);
  if (id == null) return null;
  final day = ref.watch(selectedReservationDateProvider);
  final list =
      ref.watch(reservationsForDayProvider(day)).value ?? const <Reservation>[];
  for (final r in list) {
    if (r.id == id) return r;
  }
  return null;
});

/// How every table relates to the selected reservation. Empty when nothing is
/// selected.
final selectedTableSlotsProvider = Provider<Map<String, TableSlot>>((ref) {
  final reservation = ref.watch(selectedReservationProvider);
  if (reservation == null) return const {};
  final day = ref.watch(selectedReservationDateProvider);
  final window =
      ref.watch(reservationsWindowProvider(day)).value ?? const <Reservation>[];
  final tables =
      ref.watch(allTablesProvider).value ?? const <FloorElement>[];
  return TableSlots.compute(
    reservation: reservation,
    dayReservations: window,
    tables: tables,
  );
});

/// The first active booking of each table on the selected day, used to colour
/// the floor when a future or past day is shown without a selection.
final dayTableBookingsProvider = Provider<Map<String, Reservation>>((ref) {
  final day = ref.watch(selectedReservationDateProvider);
  final list =
      ref.watch(reservationsForDayProvider(day)).value ?? const <Reservation>[];
  final active = list.where((r) => r.holdsTables).toList()
    ..sort((a, b) => a.startAt.compareTo(b.startAt));
  final result = <String, Reservation>{};
  for (final r in active) {
    for (final tableId in r.tableIds) {
      result.putIfAbsent(tableId, () => r);
    }
  }
  return result;
});

/// The activity log of one reservation (who created, edited, deleted or
/// restored it), newest first.
final reservationLogProvider = StreamProvider.autoDispose
    .family<List<ReservationLogEntry>, String>(
  (ref, reservationId) =>
      ref.watch(reservationRepositoryProvider).watchLog(reservationId),
);
