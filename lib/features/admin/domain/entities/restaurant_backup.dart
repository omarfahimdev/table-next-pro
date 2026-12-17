import 'restaurant_data.dart';

/// One document of a backup. [data] is already JSON-safe (see
/// `FirestoreValueCodec`); [children] holds sub-collection documents keyed by
/// sub-collection name.
final class BackupDocument {
  const BackupDocument({
    required this.id,
    required this.data,
    this.children = const {},
  });

  final String id;
  final Map<String, Object?> data;
  final Map<String, List<BackupDocument>> children;

  int get documentCount =>
      1 +
      children.values.fold(
        0,
        (sum, docs) => sum + docs.fold(0, (s, d) => s + d.documentCount),
      );
}

/// Every document in a backup, keyed by top-level collection name.
final class BackupData {
  const BackupData(this.collections);

  final Map<String, List<BackupDocument>> collections;

  List<BackupDocument> documents(String collection) =>
      collections[collection] ?? const [];

  /// Top-level documents per [DataScope].
  RestaurantDataCounts get counts => RestaurantDataCounts({
    for (final scope in DataScope.values)
      scope: scope.collections.fold(0, (sum, c) => sum + documents(c).length),
  });

  /// All documents including sub-collection documents.
  int get totalDocuments => collections.values.fold(
    0,
    (sum, docs) => sum + docs.fold(0, (s, d) => s + d.documentCount),
  );
}

/// A restaurant backup: provenance plus the [data].
final class BackupEnvelope {
  const BackupEnvelope({
    required this.sourceBusinessId,
    required this.sourceBusinessName,
    required this.exportedAt,
    required this.data,
  });

  final String sourceBusinessId;
  final String sourceBusinessName;

  /// UTC instant the backup was taken.
  final DateTime exportedAt;
  final BackupData data;
}
