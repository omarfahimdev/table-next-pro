import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/data/daily_stats_writer.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/firebase_providers.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/entities/reservation_log.dart';
import '../../domain/repositories/reservation_repository.dart';
import '../../domain/services/reservation_diff.dart';
import '../datasources/reservation_remote_data_source.dart';
import '../models/reservation_log_mapper.dart';
import '../models/reservation_model.dart';
import '../../../../core/l10n/app_l10n.dart';

part 'reservation_repository_impl.g.dart';

class ReservationRepositoryImpl implements ReservationRepository {
  ReservationRepositoryImpl(this._remote, this._actor);

  final ReservationRemoteDataSource _remote;

  /// The signed-in staff member, read when a write happens so every change
  /// is attributed no matter which screen made it.
  final ReservationActor Function() _actor;

  List<Reservation> _toEntities(List<ReservationModel> list) =>
      list.map((m) => m.toEntity()).toList();

  @override
  Stream<List<Reservation>> watchRange(DateTime from, DateTime to) =>
      _remote.watchRange(from, to).map(_toEntities);

  @override
  Future<List<Reservation>> fetchRange(DateTime from, DateTime to) async =>
      _toEntities(await _remote.fetchRange(from, to));

  @override
  Stream<Reservation?> watchById(String id) =>
      _remote.watchById(id).map((m) => m?.toEntity());

  @override
  Future<List<Reservation>> fetchByCustomer(String customerId, {int limit = 50}) async =>
      _toEntities(await _remote.fetchByCustomer(customerId, limit));

  void _validate(Reservation r) {
    if (r.partySize < 1) throw ValidationException(appL10n.partySizeMustBeAtLeast);
    if (r.durationMinutes < 15) throw ValidationException(appL10n.durationIsTooShort);
    if (r.customerId.isEmpty) throw ValidationException(appL10n.selectACustomer2);
  }

  @override
  Stream<List<ReservationLogEntry>> watchLog(String reservationId) =>
      _remote.watchLog(reservationId);

  @override
  Future<Reservation> create(Reservation reservation) async {
    _validate(reservation);
    final actor = _actor();
    final id = reservation.id.isEmpty ? _remote.newId() : reservation.id;
    final entity = reservation.copyWith(
      id: id,
      createdById: actor.id,
      createdByName: actor.name,
      updatedById: actor.id,
      updatedByName: actor.name,
    );
    await _remote.create(
      ReservationModel.fromEntity(entity),
      log: ReservationLogMapper.toMap(
        action: ReservationLogAction.created,
        actor: actor,
      ),
    );
    return entity;
  }

  @override
  Future<void> update(Reservation reservation, {required Reservation previous}) async {
    _validate(reservation);
    if (previous.isDeleted) {
      throw ValidationException(appL10n.reservationIsDeletedRestoreFirst);
    }
    final actor = _actor();
    final changes = ReservationDiff.between(previous, reservation);
    final onlyStatus =
        changes.length == 1 && changes.single.field == ReservationField.status;
    await _remote.update(
      ReservationModel.fromEntity(
        reservation.copyWith(updatedById: actor.id, updatedByName: actor.name),
      ),
      log: changes.isEmpty
          ? null
          : ReservationLogMapper.toMap(
              action: onlyStatus
                  ? ReservationLogAction.statusChanged
                  : ReservationLogAction.updated,
              actor: actor,
              changes: changes,
            ),
    );
  }

  @override
  Future<void> changeStatus(Reservation reservation, ReservationStatus status) {
    if (reservation.status == status) return Future.value();
    final now = Timestamp.now();
    final fields = <String, dynamic>{'status': status.name};
    final customer = <String, num>{};
    final stats = <String, num>{};

    switch (status) {
      case ReservationStatus.seated:
        fields['seatedAt'] = now;
      case ReservationStatus.completed:
        fields['completedAt'] = now;
      case ReservationStatus.cancelled:
        fields['cancelledAt'] = now;
        stats[DailyStatKeys.cancellations] = 1;
      case ReservationStatus.noShow:
        fields['cancelledAt'] = now;
        customer['noShowCount'] = 1;
        stats[DailyStatKeys.noShows] = 1;
      case ReservationStatus.pending:
      case ReservationStatus.confirmed:
        break;
    }
    // Undo counters when re-activating a cancelled / no-show booking.
    if (reservation.status == ReservationStatus.noShow) {
      customer['noShowCount'] = (customer['noShowCount'] ?? 0) - 1;
      stats[DailyStatKeys.noShows] = (stats[DailyStatKeys.noShows] ?? 0) - 1;
    } else if (reservation.status == ReservationStatus.cancelled) {
      stats[DailyStatKeys.cancellations] = (stats[DailyStatKeys.cancellations] ?? 0) - 1;
    }

    final actor = _actor();
    return _remote.changeStatus(
      model: ReservationModel.fromEntity(reservation),
      fields: {
        ...fields,
        'updatedById': actor.id,
        'updatedByName': actor.name,
      },
      customerIncrements: customer..removeWhere((_, v) => v == 0),
      statIncrements: stats..removeWhere((_, v) => v == 0),
      log: ReservationLogMapper.toMap(
        action: ReservationLogAction.statusChanged,
        actor: actor,
        changes: [
          ReservationChange(
            field: ReservationField.status,
            from: reservation.status.name,
            to: status.name,
          ),
        ],
      ),
    );
  }

  /// The counters a booking contributes while it is alive, signed: -1 takes
  /// them back (delete), +1 puts them back (restore).
  ({Map<String, num> customer, Map<String, num> stats}) _counters(
    Reservation r,
    int sign,
  ) =>
      (
        customer: {
          'reservationCount': sign,
          if (r.status == ReservationStatus.noShow) 'noShowCount': sign,
        },
        stats: {
          DailyStatKeys.reservations: sign,
          DailyStatKeys.reservationCovers: sign * r.partySize,
          if (r.status == ReservationStatus.cancelled) DailyStatKeys.cancellations: sign,
          if (r.status == ReservationStatus.noShow) DailyStatKeys.noShows: sign,
        },
      );

  @override
  Future<void> softDelete(Reservation reservation) {
    if (reservation.isDeleted) return Future.value();
    // Seated and completed bookings are tied to a bill.
    if (reservation.status == ReservationStatus.seated ||
        reservation.status == ReservationStatus.completed ||
        reservation.billId != null) {
      throw ValidationException(appL10n.cannotDeleteSeatedReservation);
    }
    final actor = _actor();
    final counters = _counters(reservation, -1);
    return _remote.changeStatus(
      model: ReservationModel.fromEntity(reservation),
      fields: {
        'deletedAt': Timestamp.now(),
        'deletedById': actor.id,
        'deletedByName': actor.name,
        'updatedById': actor.id,
        'updatedByName': actor.name,
      },
      customerIncrements: counters.customer,
      statIncrements: counters.stats,
      log: ReservationLogMapper.toMap(
        action: ReservationLogAction.deleted,
        actor: actor,
      ),
    );
  }

  @override
  Future<void> restore(Reservation reservation, {List<String>? tableIds}) {
    if (!reservation.isDeleted) return Future.value();
    final actor = _actor();
    final counters = _counters(reservation, 1);

    // Keep only the requested tables, with their labels.
    final keepIds = tableIds ?? reservation.tableIds;
    final keepLabels = <String>[];
    for (var i = 0; i < reservation.tableIds.length; i++) {
      if (keepIds.contains(reservation.tableIds[i]) &&
          i < reservation.tableLabels.length) {
        keepLabels.add(reservation.tableLabels[i]);
      }
    }
    final tablesChanged = keepIds.length != reservation.tableIds.length;

    return _remote.changeStatus(
      model: ReservationModel.fromEntity(reservation),
      fields: {
        'deletedAt': FieldValue.delete(),
        'deletedById': '',
        'deletedByName': '',
        'updatedById': actor.id,
        'updatedByName': actor.name,
        if (tablesChanged) 'tableIds': keepIds,
        if (tablesChanged) 'tableLabels': keepLabels,
      },
      customerIncrements: counters.customer,
      statIncrements: counters.stats,
      log: ReservationLogMapper.toMap(
        action: ReservationLogAction.restored,
        actor: actor,
        changes: [
          if (tablesChanged)
            ReservationChange(
              field: ReservationField.tables,
              from: reservation.tableLabels.join(', '),
              to: keepLabels.join(', '),
            ),
        ],
      ),
    );
  }

  @override
  Future<void> linkBill(String reservationId, String billId) =>
      _remote.patch(reservationId, {'billId': billId});
}

@Riverpod(keepAlive: true)
ReservationRepository reservationRepository(Ref ref) => ReservationRepositoryImpl(
      ReservationRemoteDataSource(
        ref.watch(firestoreProvider),
        ref.watch(requireBusinessIdProvider),
      ),
      () {
        final user = ref.read(currentUserProvider);
        return user == null
            ? ReservationActor.unknown
            : ReservationActor(id: user.id, name: user.name);
      },
    );
