import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../business/domain/entities/business.dart';
import 'app_user.dart';

part 'session_state.freezed.dart';

/// Lifecycle of the device session.
///
/// * [SessionNeedsActivation] – device is not linked to any business yet.
/// * [SessionLocked] – device is linked to a business; PIN required.
/// * [SessionUnlocked] – a staff member is signed in.
/// * [SessionAdminLocked] – device is linked to a super admin; PIN required.
/// * [SessionAdminUnlocked] – the super admin is signed in. They may be on
///   the platform dashboard ([actingBusinessId] is null) or viewing one of
///   the restaurants ([actingBusinessId] is set).
@freezed
sealed class SessionState with _$SessionState {
  const SessionState._();

  const factory SessionState.needsActivation() = SessionNeedsActivation;

  const factory SessionState.locked({required Business business}) =
      SessionLocked;

  const factory SessionState.unlocked({
    required Business business,
    required AppUser user,
  }) = SessionUnlocked;

  const factory SessionState.adminLocked({
    required AppUser user,
    String? actingBusinessId,
  }) = SessionAdminLocked;

  const factory SessionState.adminUnlocked({
    required AppUser user,
    String? actingBusinessId,
  }) = SessionAdminUnlocked;

  Business? get businessOrNull => switch (this) {
    SessionNeedsActivation() => null,
    SessionLocked(:final business) => business,
    SessionUnlocked(:final business) => business,
    SessionAdminLocked() || SessionAdminUnlocked() => null,
  };

  AppUser? get userOrNull => switch (this) {
    SessionUnlocked(:final user) => user,
    SessionAdminLocked(:final user) => user,
    SessionAdminUnlocked(:final user) => user,
    _ => null,
  };

  /// Business whose data is currently being used. For a super admin this is
  /// the restaurant they opened, or null while on the platform dashboard.
  String? get activeBusinessId => switch (this) {
    SessionLocked(:final business) => business.id,
    SessionUnlocked(:final business) => business.id,
    SessionAdminLocked(:final actingBusinessId) => actingBusinessId,
    SessionAdminUnlocked(:final actingBusinessId) => actingBusinessId,
    SessionNeedsActivation() => null,
  };

  bool get isUnlocked =>
      this is SessionUnlocked || this is SessionAdminUnlocked;

  bool get isAdmin =>
      this is SessionAdminLocked || this is SessionAdminUnlocked;
}

/// Device ↔ business link persisted in secure storage.
@freezed
abstract class DeviceActivation with _$DeviceActivation {
  const factory DeviceActivation({
    required String businessId,
    required String activatedByUserId,
    required DateTime activatedAt,

    /// When true the device belongs to a super admin and is not linked to a
    /// single restaurant. [businessId] is empty in that case.
    @Default(false) bool isPlatformAdmin,
  }) = _DeviceActivation;
}
