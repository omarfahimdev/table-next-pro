import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../billing/presentation/controllers/bill_actions.dart';
import '../../data/repositories/reservation_repository_impl.dart';
import '../../domain/entities/reservation.dart';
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
