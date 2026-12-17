import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../business/domain/entities/business.dart';
import '../../data/repositories/restaurant_data_repository_impl.dart';
import '../../domain/entities/restaurant_backup.dart';
import '../../domain/entities/restaurant_data.dart';
import '../../domain/repositories/restaurant_data_repository.dart';
import '../../domain/services/backup_codec.dart';

/// Live document counts per [DataScope] for one restaurant.
final restaurantDataCountsProvider = FutureProvider.autoDispose
    .family<RestaurantDataCounts, String>(
      (ref, businessId) =>
          ref.watch(restaurantDataRepositoryProvider).counts(businessId),
    );

/// Progress of the running data operation, or idle.
@immutable
class DataOperationState {
  const DataOperationState({this.progress});

  final DataProgress? progress;

  bool get isRunning => progress != null;
}

/// Runs one long data operation at a time (clear, backup, restore) and
/// exposes its progress. Errors propagate to the caller to display.
class DataOperationController extends Notifier<DataOperationState> {
  @override
  DataOperationState build() => const DataOperationState();

  RestaurantDataRepository get _repo =>
      ref.read(restaurantDataRepositoryProvider);

  Future<T> _run<T>(Future<T> Function(DataProgressCallback report) job) async {
    assert(!state.isRunning, 'A data operation is already running');
    state = const DataOperationState(progress: DataProgress(DataTask.checking));
    try {
      return await job((p) => state = DataOperationState(progress: p));
    } finally {
      state = const DataOperationState();
    }
  }

  Future<void> clear(Business business, Set<DataScope> scopes) async {
    try {
      await _run((report) => _repo.clear(business.id, scopes, onProgress: report));
    } finally {
      ref.invalidate(restaurantDataCountsProvider(business.id));
    }
  }

  /// Reads the restaurant's data and returns the backup file's bytes.
  Future<Uint8List> backup(Business business) => _run((report) async {
    final envelope = await _repo.createBackup(
      business.id,
      business.name,
      onProgress: report,
    );
    // Encoding a large backup is CPU work: keep it off the UI isolate.
    return compute(BackupCodec.encode, envelope);
  });

  Future<RestoreResult> restore(
    Business business,
    BackupEnvelope backup,
    RestoreMode mode,
  ) async {
    try {
      return await _run(
        (report) => _repo.restore(
          business.id,
          backup.data,
          mode,
          onProgress: report,
        ),
      );
    } finally {
      ref.invalidate(restaurantDataCountsProvider(business.id));
    }
  }
}

final dataOperationControllerProvider =
    NotifierProvider<DataOperationController, DataOperationState>(
      DataOperationController.new,
    );
