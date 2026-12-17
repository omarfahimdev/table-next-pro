import '../entities/reservation.dart';
import '../entities/reservation_log.dart';

abstract interface class ReservationRepository {
  /// Reservations starting within [from, to), ordered by start time.
  ///
  /// Includes soft-deleted ones (see [Reservation.isDeleted]) so they can be
  /// listed as inactive and restored.
  Stream<List<Reservation>> watchRange(DateTime from, DateTime to);

  Future<List<Reservation>> fetchRange(DateTime from, DateTime to);

  Stream<Reservation?> watchById(String id);

  /// Latest reservations of a customer (most recent first).
  Future<List<Reservation>> fetchByCustomer(String customerId, {int limit});

  /// Who did what to a reservation, newest first.
  Stream<List<ReservationLogEntry>> watchLog(String reservationId);

  /// Creates the reservation and bumps customer / daily counters atomically.
  /// The signed-in user is recorded as its creator.
  Future<Reservation> create(Reservation reservation);

  /// Saves an edit. [previous] is the version the editor started from; the
  /// difference is written to the activity log with the signed-in user.
  Future<void> update(Reservation reservation, {required Reservation previous});

  /// Changes status with timestamps and side effects (no-show counter...).
  Future<void> changeStatus(Reservation reservation, ReservationStatus status);

  /// Soft delete: the reservation stays (inactive, with who deleted it and
  /// when), releases its tables and leaves the day's counters.
  Future<void> softDelete(Reservation reservation);

  /// Undoes [softDelete]. [tableIds] are the tables it takes back; pass only
  /// the ones still free (defaults to all it held).
  Future<void> restore(Reservation reservation, {List<String>? tableIds});

  Future<void> linkBill(String reservationId, String billId);
}
