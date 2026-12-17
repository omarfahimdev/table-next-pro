import '../entities/restaurant_backup.dart';
import '../entities/restaurant_data.dart';

/// Platform-level data tools for one restaurant: counting, clearing,
/// backing up and restoring its records.
///
/// Staff accounts and the restaurant profile are never touched.
abstract interface class RestaurantDataRepository {
  /// Document counts per [DataScope], read from the server.
  Future<RestaurantDataCounts> counts(String businessId);

  /// Permanently deletes every document of [scopes].
  Future<void> clear(
    String businessId,
    Set<DataScope> scopes, {
    DataProgressCallback? onProgress,
  });

  /// Reads all of the restaurant's data into a backup.
  Future<BackupEnvelope> createBackup(
    String businessId,
    String businessName, {
    DataProgressCallback? onProgress,
  });

  /// Writes [backup] into the restaurant [businessId].
  Future<RestoreResult> restore(
    String businessId,
    BackupData backup,
    RestoreMode mode, {
    DataProgressCallback? onProgress,
  });
}
