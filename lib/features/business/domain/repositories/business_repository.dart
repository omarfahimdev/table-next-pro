import '../entities/business.dart';

abstract interface class BusinessRepository {
  /// Fetches a business from the server, falling back to the local cache.
  Future<Business> getBusiness(String businessId);

  /// Last cached copy of the business (for instant/offline start-up).
  Business? getCachedBusiness();

  Stream<Business> watchBusiness(String businessId);

  /// Every business in the platform (super admin only).
  Stream<List<Business>> watchAllBusinesses();

  Future<List<Business>> getAllBusinesses();

  /// Creates a business and returns its id.
  Future<String> createBusiness(Business business);

  Future<void> updateBusiness(Business business);

  /// Updates only the restaurant-side access rules / quotas.
  Future<void> updateBusinessAccess(Business business);

  /// Enables or suspends a business without touching the local cache.
  Future<void> setBusinessActive(String businessId, {required bool active});

  Future<void> clearCache();
}
