import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/firebase_providers.dart';
import '../../domain/entities/restaurant_backup.dart';
import '../../domain/entities/restaurant_data.dart';
import '../../domain/repositories/restaurant_data_repository.dart';
import '../datasources/restaurant_data_remote_data_source.dart';

class RestaurantDataRepositoryImpl implements RestaurantDataRepository {
  RestaurantDataRepositoryImpl(this._remote);

  final RestaurantDataRemoteDataSource _remote;

  /// Runs [action], translating infrastructure errors into [AppException]s.
  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AppException {
      rethrow;
    } catch (e, s) {
      throw mapToAppException(e, s);
    }
  }

  @override
  Future<RestaurantDataCounts> counts(String businessId) => _guard(() async {
    final byCollection = await _remote.countCollections(businessId);
    return RestaurantDataCounts({
      for (final scope in DataScope.values)
        scope: scope.collections.fold(
          0,
          (sum, name) => sum + (byCollection[name] ?? 0),
        ),
    });
  });

  @override
  Future<void> clear(
    String businessId,
    Set<DataScope> scopes, {
    DataProgressCallback? onProgress,
  }) => _guard(() async {
    onProgress?.call(const DataProgress(DataTask.checking));
    await _remote.ensureReachable(businessId);

    final counts = await this.counts(businessId);
    final total = scopes.fold<int>(0, (sum, s) => sum + counts.of(s));
    var done = 0;

    for (final scope in scopes) {
      for (final collection in scope.collections) {
        await _remote.clearCollection(
          businessId,
          collection,
          onDeleted: (n) {
            done += n;
            onProgress?.call(
              DataProgress(
                DataTask.deleting,
                done: done,
                total: total,
                scope: scope,
              ),
            );
          },
        );
      }
    }
  });

  @override
  Future<BackupEnvelope> createBackup(
    String businessId,
    String businessName, {
    DataProgressCallback? onProgress,
  }) => _guard(() async {
    onProgress?.call(const DataProgress(DataTask.checking));
    await _remote.ensureReachable(businessId);

    final exportedAt = DateTime.now().toUtc();
    final counts = await this.counts(businessId);
    final total = counts.total;
    onProgress?.call(DataProgress(DataTask.reading, total: total));

    var read = 0;
    final data = await _remote.exportAll(
      businessId,
      onRead: (n) {
        read += n;
        onProgress?.call(
          DataProgress(DataTask.reading, done: read, total: total),
        );
      },
    );
    return BackupEnvelope(
      sourceBusinessId: businessId,
      sourceBusinessName: businessName,
      exportedAt: exportedAt,
      data: data,
    );
  });

  @override
  Future<RestoreResult> restore(
    String businessId,
    BackupData backup,
    RestoreMode mode, {
    DataProgressCallback? onProgress,
  }) => _guard(() async {
    onProgress?.call(const DataProgress(DataTask.checking));
    await _remote.ensureReachable(businessId);

    final total = backup.totalDocuments;
    final written = await _remote.writeAll(
      businessId,
      backup,
      onWritten: (n) => onProgress?.call(
        DataProgress(DataTask.writing, done: n, total: total),
      ),
    );

    var removed = 0;
    if (mode == RestoreMode.replace) {
      onProgress?.call(const DataProgress(DataTask.deleting));
      removed = await _remote.pruneMissing(
        businessId,
        backup,
        onRemoved: (n) =>
            onProgress?.call(DataProgress(DataTask.deleting, done: n)),
      );
    }
    return RestoreResult(written: written, removed: removed);
  });
}

final restaurantDataRepositoryProvider = Provider<RestaurantDataRepository>(
  (ref) => RestaurantDataRepositoryImpl(
    RestaurantDataRemoteDataSource(ref.watch(firestoreProvider)),
  ),
);
