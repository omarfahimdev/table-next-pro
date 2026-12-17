import '../entities/reservation.dart';
import '../entities/reservation_log.dart';

/// Works out which fields an edit changed, for the activity log.
abstract final class ReservationDiff {
  static List<ReservationChange> between(Reservation before, Reservation after) {
    final changes = <ReservationChange>[];

    void check(ReservationField field, String from, String to) {
      if (from != to) {
        changes.add(ReservationChange(field: field, from: from, to: to));
      }
    }

    check(ReservationField.guest, before.customerName, after.customerName);
    check(ReservationField.phone, before.customerPhone, after.customerPhone);
    check(
      ReservationField.partySize,
      '${before.partySize}',
      '${after.partySize}',
    );
    check(
      ReservationField.time,
      before.startAt.toUtc().toIso8601String(),
      after.startAt.toUtc().toIso8601String(),
    );
    check(
      ReservationField.duration,
      '${before.durationMinutes}',
      '${after.durationMinutes}',
    );
    check(
      ReservationField.tables,
      before.tableLabels.join(', '),
      after.tableLabels.join(', '),
    );
    check(ReservationField.status, before.status.name, after.status.name);
    check(ReservationField.source, before.source.name, after.source.name);
    check(ReservationField.occasion, before.occasion.name, after.occasion.name);
    check(ReservationField.notes, before.notes, after.notes);
    return changes;
  }
}
