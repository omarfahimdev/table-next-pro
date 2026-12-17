import '../../../floor_plan/domain/entities/floor_element.dart';
import '../entities/reservation.dart';
import 'table_availability.dart';

/// How a table relates to one selected reservation.
enum TableSlotState {
  /// Assigned to the reservation.
  focused,

  /// Not assigned yet, but the best fit for the party and free for the slot.
  suggested,

  /// Free for the reservation's whole time slot.
  free,

  /// Held by another booking that overlaps the reservation's time slot.
  taken,
}

/// The state of one table for one reservation.
final class TableSlot {
  const TableSlot(this.state, {this.other});

  final TableSlotState state;

  /// The overlapping booking: why a table is [TableSlotState.taken], or the
  /// clash on a [TableSlotState.focused] table that is double-booked.
  final Reservation? other;

  /// An assigned table that another booking also holds.
  bool get clashes => state == TableSlotState.focused && other != null;
}

/// Pure logic behind the floor view of a selected reservation.
abstract final class TableSlots {
  /// Classifies every table in [tables] for [reservation].
  ///
  /// [dayReservations] should cover the reservation's time slot, including
  /// bookings that cross midnight.
  static Map<String, TableSlot> compute({
    required Reservation reservation,
    required Iterable<Reservation> dayReservations,
    required List<FloorElement> tables,
  }) {
    final conflicts = TableAvailability.conflicts(
      reservations: dayReservations,
      start: reservation.startAt,
      end: reservation.endAt,
      excludeReservationId: reservation.id,
    );
    // A deleted booking has let go of its tables.
    final mine = reservation.isDeleted ? <String>{} : reservation.tableIds.toSet();

    final suggested = mine.isEmpty && reservation.holdsTables
        ? TableAvailability.suggest(
            tables: tables,
            unavailableIds: conflicts.keys.toSet(),
            partySize: reservation.partySize,
          ).map((t) => t.id).toSet()
        : const <String>{};

    final result = <String, TableSlot>{};
    for (final table in tables) {
      if (!table.isTable) continue;
      final other = conflicts[table.id];
      if (mine.contains(table.id)) {
        result[table.id] = TableSlot(TableSlotState.focused, other: other);
      } else if (other != null) {
        result[table.id] = TableSlot(TableSlotState.taken, other: other);
      } else if (suggested.contains(table.id)) {
        result[table.id] = const TableSlot(TableSlotState.suggested);
      } else {
        result[table.id] = const TableSlot(TableSlotState.free);
      }
    }
    return result;
  }
}
