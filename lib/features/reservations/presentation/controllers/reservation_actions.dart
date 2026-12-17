import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../../core/utils/app_haptics.dart';
import '../../../billing/presentation/controllers/bill_actions.dart';
import '../../data/repositories/reservation_repository_impl.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/services/table_availability.dart';
import '../../../../core/l10n/app_l10n.dart';

/// Status transitions available from a given status.
List<ReservationStatus> nextStatuses(ReservationStatus s) => switch (s) {
      ReservationStatus.pending => [
          ReservationStatus.confirmed,
          ReservationStatus.seated,
          ReservationStatus.cancelled,
          ReservationStatus.noShow,
        ],
      ReservationStatus.confirmed => [
          ReservationStatus.seated,
          ReservationStatus.cancelled,
          ReservationStatus.noShow,
        ],
      ReservationStatus.seated => [ReservationStatus.completed],
      ReservationStatus.completed => const [],
      ReservationStatus.cancelled || ReservationStatus.noShow => [ReservationStatus.confirmed],
    };

/// The forward action offered first for a booking in [status], or null when
/// only a destructive one (cancel) would be left.
ReservationStatus? primaryStatusAction(ReservationStatus status) {
  final next = nextStatuses(status);
  if (next.isEmpty || next.first == ReservationStatus.cancelled) return null;
  return next.first;
}

/// Button label for moving a booking to [status].
String reservationActionLabel(ReservationStatus status) => switch (status) {
      ReservationStatus.confirmed => appL10n.confirm,
      ReservationStatus.seated => appL10n.seat,
      ReservationStatus.completed => appL10n.complete2,
      ReservationStatus.cancelled => appL10n.cancel,
      ReservationStatus.noShow => appL10n.noShow,
      ReservationStatus.pending => appL10n.pending,
    };

/// Applies a status change with confirmations and side effects.
/// Seating a guest opens a bill for the reserved tables.
Future<void> applyReservationStatus(
  BuildContext context,
  WidgetRef ref,
  Reservation reservation,
  ReservationStatus status,
) async {
  if (status == ReservationStatus.cancelled || status == ReservationStatus.noShow) {
    final ok = await showConfirmDialog(
      context,
      title: status == ReservationStatus.cancelled ? appL10n.cancelReservation : appL10n.markAsNoShow,
      message: appL10n.theTablesWillBeReleased(reservation.customerName, appL10n.guestsCount(reservation.partySize)),
      confirmLabel: status == ReservationStatus.cancelled ? appL10n.cancelBooking : appL10n.markNoShow,
      cancelLabel: appL10n.keep,
      destructive: true,
    );
    if (!ok) return;
  }
  try {
    if (status == ReservationStatus.seated) {
      if (reservation.tableIds.isEmpty) {
        await ref.read(reservationRepositoryProvider).changeStatus(reservation, status);
        if (context.mounted) context.showSnack(appL10n.guestSeated);
        return;
      }
      final bill = await ref.read(billActionsProvider).openBill(reservation: reservation);
      if (context.mounted) {
        context.showSnack(appL10n.seatedBillOpened(reservation.customerName));
        context.go(AppRoutes.bill(bill.id));
      }
      return;
    }
    await ref.read(reservationRepositoryProvider).changeStatus(reservation, status);
    if (context.mounted) context.showSnack(appL10n.markedAs(status.label.toLowerCase()));
  } catch (e) {
    if (context.mounted) context.showError(e);
  }
}

/// Whether [reservation] can be deleted: seated and completed bookings are
/// tied to a bill, and a deleted one is already gone.
bool canDeleteReservation(Reservation reservation) =>
    !reservation.isDeleted &&
    reservation.status != ReservationStatus.seated &&
    reservation.status != ReservationStatus.completed &&
    reservation.billId == null;

/// Soft-deletes after asking for confirmation. Returns whether it was deleted.
Future<bool> deleteReservation(
  BuildContext context,
  WidgetRef ref,
  Reservation reservation,
) async {
  final ok = await showConfirmDialog(
    context,
    title: appL10n.deleteReservationTitle,
    message: appL10n.deleteReservationMessage(
      reservation.customerName,
      appL10n.guestsCount(reservation.partySize),
    ),
    confirmLabel: appL10n.delete2,
    cancelLabel: appL10n.keep,
    destructive: true,
  );
  if (!ok) return false;
  try {
    await ref.read(reservationRepositoryProvider).softDelete(reservation);
    AppHaptics.commit();
    if (context.mounted) context.showSnack(appL10n.reservationDeleted);
    return true;
  } catch (e) {
    if (context.mounted) context.showError(e);
    return false;
  }
}

/// Restores a deleted reservation after asking for confirmation.
///
/// The tables are taken back only if nobody booked them in the meantime;
/// otherwise the booking returns without them and the user is told.
/// Returns whether it was restored.
Future<bool> restoreReservation(
  BuildContext context,
  WidgetRef ref,
  Reservation reservation,
) async {
  final ok = await showConfirmDialog(
    context,
    title: appL10n.restoreReservationTitle,
    message: appL10n.restoreReservationMessage(
      reservation.customerName,
      appL10n.guestsCount(reservation.partySize),
    ),
    confirmLabel: appL10n.restore,
    cancelLabel: appL10n.cancel,
  );
  if (!ok) return false;
  try {
    final repo = ref.read(reservationRepositoryProvider);
    final nearby = await repo.fetchRange(
      reservation.startAt.subtract(const Duration(hours: 12)),
      reservation.endAt.add(const Duration(hours: 12)),
    );
    final taken = TableAvailability.conflicts(
      reservations: nearby,
      start: reservation.startAt,
      end: reservation.endAt,
      excludeReservationId: reservation.id,
    );
    final free = [
      for (final id in reservation.tableIds)
        if (!taken.containsKey(id)) id,
    ];
    await repo.restore(reservation, tableIds: free);
    AppHaptics.commit();
    if (!context.mounted) return true;

    final lost = [
      for (var i = 0; i < reservation.tableIds.length; i++)
        if (taken.containsKey(reservation.tableIds[i]) &&
            i < reservation.tableLabels.length)
          reservation.tableLabels[i],
    ];
    context.showSnack(
      lost.isEmpty
          ? appL10n.reservationRestored
          : appL10n.restoredTablesTaken(lost.join(', ')),
    );
    return true;
  } catch (e) {
    if (context.mounted) context.showError(e);
    return false;
  }
}
