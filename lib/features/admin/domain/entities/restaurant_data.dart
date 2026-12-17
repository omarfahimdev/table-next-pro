import '../../../../core/constants/firestore_paths.dart';

/// A group of a restaurant's records that the super admin can clear or
/// back up as one unit.
enum DataScope {
  /// Bookings, together with their activity logs.
  reservations([FirestoreCollections.reservations]),

  /// Guest records.
  customers([FirestoreCollections.customers]),

  /// Floors and the tables / walls placed on them.
  floorPlan([FirestoreCollections.floors, FirestoreCollections.floorElements]),

  /// Menu categories and items.
  menu([FirestoreCollections.menuCategories, FirestoreCollections.menuItems]),

  /// Bills and the bill-number counter (clearing bills restarts numbering).
  bills([FirestoreCollections.bills, FirestoreCollections.counters]),

  /// Daily dashboard statistics.
  statistics([FirestoreCollections.dailyStats]);

  const DataScope(this.collections);

  /// Top-level collections (under `businesses/{id}`) that make up this scope.
  final List<String> collections;

  /// Sub-collections that live under each document of [collection].
  static List<String> subcollectionsOf(String collection) =>
      collection == FirestoreCollections.reservations
      ? const [FirestoreCollections.reservationLogs]
      : const [];

  /// Every collection a backup or clear may touch.
  static Set<String> get allCollections => {
    for (final scope in values) ...scope.collections,
  };

  /// The scope a [collection] belongs to.
  static DataScope? ofCollection(String collection) {
    for (final scope in values) {
      if (scope.collections.contains(collection)) return scope;
    }
    return null;
  }
}

/// Number of documents per [DataScope] (top-level documents only).
final class RestaurantDataCounts {
  const RestaurantDataCounts(this.perScope);

  final Map<DataScope, int> perScope;

  int of(DataScope scope) => perScope[scope] ?? 0;

  int get total => perScope.values.fold(0, (sum, n) => sum + n);

  bool get isEmpty => total == 0;
}

/// What a long-running data operation is currently doing.
enum DataTask { checking, reading, writing, deleting }

/// Progress of a long-running data operation.
final class DataProgress {
  const DataProgress(this.task, {this.done = 0, this.total, this.scope});

  final DataTask task;
  final int done;

  /// Total number of documents when known, else null (indeterminate).
  final int? total;
  final DataScope? scope;

  /// 0..1, or null while indeterminate.
  double? get fraction {
    final t = total;
    if (t == null || t <= 0) return null;
    return (done / t).clamp(0, 1).toDouble();
  }
}

typedef DataProgressCallback = void Function(DataProgress progress);

/// How a backup is applied to a restaurant.
enum RestoreMode {
  /// Make the restaurant's data match the backup: documents in the backup are
  /// written, and documents that are not in it are removed afterwards.
  replace,

  /// Write the backup's documents over documents with the same id and leave
  /// everything else untouched.
  merge,
}

/// Outcome of a restore.
final class RestoreResult {
  const RestoreResult({required this.written, required this.removed});

  final int written;
  final int removed;
}
