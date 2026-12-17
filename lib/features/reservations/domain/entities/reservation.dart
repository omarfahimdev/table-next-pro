import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/l10n/app_l10n.dart';

part 'reservation.freezed.dart';

enum ReservationStatus {
  pending,
  confirmed,
  seated,
  completed,
  cancelled,
  noShow;
  String get label => switch (this) {
    ReservationStatus.pending => appL10n.pending,
    ReservationStatus.confirmed => appL10n.confirmed,
    ReservationStatus.seated => appL10n.seated,
    ReservationStatus.completed => appL10n.completed,
    ReservationStatus.cancelled => appL10n.cancelled,
    ReservationStatus.noShow => appL10n.noShow,
  };


  /// Statuses that hold the table.
  bool get isActive =>
      this == ReservationStatus.pending || this == ReservationStatus.confirmed || this == ReservationStatus.seated;

  bool get isFinal => !isActive;
}

enum ReservationSource {
  phone,
  walkIn,
  online,
  social,
  other;
  String get label => switch (this) {
    ReservationSource.phone => appL10n.phone,
    ReservationSource.walkIn => appL10n.walkIn,
    ReservationSource.online => appL10n.online,
    ReservationSource.social => appL10n.socialMedia,
    ReservationSource.other => appL10n.other,
  };

}

enum ReservationOccasion {
  none,
  birthday,
  anniversary,
  business,
  date,
  family,
  celebration;
  String get label => switch (this) {
    ReservationOccasion.none => appL10n.none,
    ReservationOccasion.birthday => appL10n.birthday2,
    ReservationOccasion.anniversary => appL10n.anniversary,
    ReservationOccasion.business => appL10n.business,
    ReservationOccasion.date => appL10n.dateNight,
    ReservationOccasion.family => appL10n.family,
    ReservationOccasion.celebration => appL10n.celebration,
  };

}

@freezed
abstract class Reservation with _$Reservation {
  const Reservation._();

  const factory Reservation({
    required String id,
    required String customerId,
    required String customerName,
    required String customerPhone,
    required int partySize,
    required DateTime startAt,
    required int durationMinutes,
    @Default(<String>[]) List<String> tableIds,
    @Default(<String>[]) List<String> tableLabels,
    @Default(ReservationStatus.confirmed) ReservationStatus status,
    @Default(ReservationSource.phone) ReservationSource source,
    @Default(ReservationOccasion.none) ReservationOccasion occasion,
    @Default('') String notes,
    @Default('') String createdById,
    @Default('') String createdByName,
    String? billId,
    DateTime? seatedAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
    DateTime? createdAt,
    DateTime? updatedAt,

    /// Who saved the latest change (the creator until someone edits it).
    @Default('') String updatedById,
    @Default('') String updatedByName,

    /// Soft delete: a deleted reservation is kept for the history, shown as
    /// inactive, and no longer holds its tables. See [isDeleted].
    DateTime? deletedAt,
    @Default('') String deletedById,
    @Default('') String deletedByName,
  }) = _Reservation;

  /// Whether the booking was soft-deleted (it can still be restored).
  bool get isDeleted => deletedAt != null;

  /// Whether the booking currently holds its tables and counts in the day's
  /// numbers: an active status that has not been deleted.
  bool get holdsTables => status.isActive && !isDeleted;

  DateTime get endAt => startAt.add(Duration(minutes: durationMinutes));

  String get tablesLabel => tableLabels.isEmpty ? appL10n.noTable : tableLabels.join(', ');

  bool overlaps(DateTime start, DateTime end) => startAt.isBefore(end) && start.isBefore(endAt);

  bool get isLate =>
      (status == ReservationStatus.pending || status == ReservationStatus.confirmed) &&
      DateTime.now().isAfter(startAt.add(const Duration(minutes: 15)));
}
