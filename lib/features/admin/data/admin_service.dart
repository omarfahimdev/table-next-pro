import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../auth/data/repositories/auth_repository_impl.dart';
import '../../auth/data/repositories/user_repository_impl.dart';
import '../../auth/domain/entities/app_user.dart';
import '../../auth/domain/entities/user_role.dart';
import '../../auth/domain/repositories/auth_repository.dart';
import '../../auth/domain/repositories/user_repository.dart';
import '../../business/data/repositories/business_repository_impl.dart';
import '../../business/domain/entities/business.dart';
import '../../business/domain/repositories/business_repository.dart';
import '../../../core/l10n/app_l10n.dart';

/// Platform-level operations available only to a super admin.
class AdminService {
  AdminService(this._auth, this._businesses, this._users);

  final AuthRepository _auth;
  final BusinessRepository _businesses;
  final UserRepository _users;

  Stream<List<Business>> watchBusinesses() => _businesses.watchAllBusinesses();

  Future<List<Business>> getBusinesses() => _businesses.getAllBusinesses();

  /// Creates a new restaurant with its first owner account.
  Future<AppUser> createRestaurant({
    required Business business,
    required String ownerName,
    required String username,
    required String pin,
  }) => _auth.provisionBusiness(
    business: business,
    ownerName: ownerName,
    username: username,
    pin: pin,
  );

  /// Enables or suspends a restaurant.
  Future<void> setActive(String businessId, {required bool active}) =>
      _businesses.setBusinessActive(businessId, active: active);

  /// Updates the restaurant-side access rules / quotas.
  Future<void> updateAccess(Business business) =>
      _businesses.updateBusinessAccess(business);

  /// Replaces the PIN of the restaurant's owner account.
  ///
  /// Works without knowing the current PIN, so the super admin can hand a
  /// locked-out restaurant a fresh PIN.
  Future<void> resetOwnerPin(
    String businessId, {
    required String newPin,
  }) async {
    final users = await _users.getUsers(businessId);
    AppUser? owner;
    // Prefer an active owner, but allow recovering an inactive one too.
    for (final user in users) {
      if (user.role != UserRole.owner) continue;
      owner = user;
      if (user.active) break;
    }
    if (owner == null) {
      throw NotFoundException(appL10n.noOwnerAccountWasFoundFor);
    }
    await _users.updateUser(owner, newPin: newPin);
  }
}

final adminServiceProvider = Provider<AdminService>((ref) {
  return AdminService(
    ref.watch(authRepositoryProvider),
    ref.watch(businessRepositoryProvider),
    ref.watch(userRepositoryProvider),
  );
});

/// Live list of every restaurant in the platform.
final adminBusinessesProvider = StreamProvider<List<Business>>((ref) {
  return ref.watch(adminServiceProvider).watchBusinesses();
});
