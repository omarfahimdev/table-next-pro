import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_paths.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/restaurant_backup.dart';
import '../../domain/entities/restaurant_data.dart';
import '../codecs/firestore_value_codec.dart';

/// Bulk Firestore access for the super admin's data tools.
///
/// Every read goes to the server (never the local cache) so a clear or a
/// backup always acts on what is really stored, and fails fast when offline.
class RestaurantDataRemoteDataSource {
  RestaurantDataRemoteDataSource(this._db) : _codec = FirestoreValueCodec(_db);

  final FirebaseFirestore _db;
  final FirestoreValueCodec _codec;

  static const GetOptions _server = GetOptions(source: Source.server);

  /// Documents per page (a write batch holds at most 500 operations).
  static const int _pageSize = 300;

  /// Pages whose sub-collections are read at the same time.
  static const int _parallel = 10;

  static const Duration _timeout = Duration(seconds: 60);

  CollectionReference<Map<String, dynamic>> _col(
    String businessId,
    String name,
  ) => _db.collection('${FirestorePaths.business(businessId)}/$name');

  /// Throws [NetworkException] when the server cannot be reached and
  /// [NotFoundException] when the restaurant does not exist.
  Future<void> ensureReachable(String businessId) async {
    final snap = await _db
        .doc(FirestorePaths.business(businessId))
        .get(_server)
        .timeout(const Duration(seconds: 15));
    if (!snap.exists) throw const NotFoundException();
  }

  Future<Map<String, int>> countCollections(String businessId) async {
    final names = DataScope.allCollections.toList();
    final counts = await Future.wait([
      for (final name in names)
        _col(businessId, name)
            .count()
            .get(source: AggregateSource.server)
            .then((s) => s.count ?? 0),
    ]);
    return {for (var i = 0; i < names.length; i++) names[i]: counts[i]};
  }

  // ---------------------------------------------------------------- clear

  /// Deletes every document of [name] (and its sub-collections). Calls
  /// [onDeleted] with the number of top-level documents after each page.
  Future<void> clearCollection(
    String businessId,
    String name, {
    required void Function(int deleted) onDeleted,
  }) async {
    final col = _col(businessId, name);
    final subs = DataScope.subcollectionsOf(name);
    while (true) {
      final page = await col.limit(_pageSize).get(_server);
      if (page.docs.isEmpty) return;

      final writer = _BatchWriter(_db);
      for (final doc in page.docs) {
        for (final sub in subs) {
          for (final ref in await _listRefs(doc.reference.collection(sub))) {
            await writer.delete(ref);
          }
        }
        await writer.delete(doc.reference);
      }
      await writer.flush();
      onDeleted(page.docs.length);
    }
  }

  // --------------------------------------------------------------- export

  /// Reads every document of every backed-up collection. [onRead] receives the
  /// number of top-level documents read after each page.
  Future<BackupData> exportAll(
    String businessId, {
    required void Function(int read) onRead,
  }) async {
    final collections = <String, List<BackupDocument>>{};
    for (final name in DataScope.allCollections) {
      collections[name] = await _readCollection(businessId, name, onRead);
    }
    return BackupData(collections);
  }

  Future<List<BackupDocument>> _readCollection(
    String businessId,
    String name,
    void Function(int read) onRead,
  ) async {
    final col = _col(businessId, name);
    final subs = DataScope.subcollectionsOf(name);
    final docs = <BackupDocument>[];
    DocumentSnapshot<Map<String, dynamic>>? last;

    while (true) {
      var query = col.orderBy(FieldPath.documentId).limit(_pageSize);
      if (last != null) query = query.startAfterDocument(last);
      final page = await query.get(_server);
      if (page.docs.isEmpty) break;

      for (var i = 0; i < page.docs.length; i += _parallel) {
        final chunk = page.docs.skip(i).take(_parallel);
        docs.addAll(
          await Future.wait([
            for (final doc in chunk) _readDocument(doc, subs),
          ]),
        );
      }
      last = page.docs.last;
      onRead(page.docs.length);
      if (page.docs.length < _pageSize) break;
    }
    return docs;
  }

  Future<BackupDocument> _readDocument(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
    List<String> subs,
  ) async {
    final children = <String, List<BackupDocument>>{};
    for (final sub in subs) {
      final snap = await doc.reference
          .collection(sub)
          .orderBy(FieldPath.documentId)
          .get(_server);
      if (snap.docs.isEmpty) continue;
      children[sub] = [
        for (final child in snap.docs)
          BackupDocument(
            id: child.id,
            data: _codec.encodeMap(child.data()),
          ),
      ];
    }
    return BackupDocument(
      id: doc.id,
      data: _codec.encodeMap(doc.data()),
      children: children,
    );
  }

  // --------------------------------------------------------------- import

  /// Writes every document of [data], replacing documents with the same id.
  /// [onWritten] receives the running number of documents written.
  Future<int> writeAll(
    String businessId,
    BackupData data, {
    required void Function(int written) onWritten,
  }) async {
    final writer = _BatchWriter(_db);
    var written = 0;
    for (final entry in data.collections.entries) {
      final col = _col(businessId, entry.key);
      for (final doc in entry.value) {
        final ref = col.doc(doc.id);
        await writer.set(ref, _codec.decodeMap(doc.data));
        written++;
        for (final sub in doc.children.entries) {
          for (final child in sub.value) {
            await writer.set(
              ref.collection(sub.key).doc(child.id),
              _codec.decodeMap(child.data),
            );
            written++;
          }
        }
        if (written % 50 == 0) onWritten(written);
      }
    }
    await writer.flush();
    onWritten(written);
    return written;
  }

  /// Deletes every stored document that [data] does not contain, in every
  /// backed-up collection. Returns how many documents were removed.
  Future<int> pruneMissing(
    String businessId,
    BackupData data, {
    required void Function(int removed) onRemoved,
  }) async {
    final writer = _BatchWriter(_db);
    var removed = 0;

    for (final name in DataScope.allCollections) {
      final col = _col(businessId, name);
      final subs = DataScope.subcollectionsOf(name);
      final kept = {for (final d in data.documents(name)) d.id: d};

      final existing = await _listRefs(col);
      for (final ref in existing) {
        final keptDoc = kept[ref.id];
        if (keptDoc == null) {
          for (final sub in subs) {
            for (final child in await _listRefs(ref.collection(sub))) {
              await writer.delete(child);
              removed++;
            }
          }
          await writer.delete(ref);
          removed++;
        } else {
          for (final sub in subs) {
            final keepIds = {
              for (final c in keptDoc.children[sub] ?? const <BackupDocument>[])
                c.id,
            };
            for (final child in await _listRefs(ref.collection(sub))) {
              if (keepIds.contains(child.id)) continue;
              await writer.delete(child);
              removed++;
            }
          }
        }
      }
      onRemoved(removed);
    }
    await writer.flush();
    onRemoved(removed);
    return removed;
  }

  /// All document references of [query], read with a cursor so writes that
  /// are still queued in a batch do not matter.
  Future<List<DocumentReference<Map<String, dynamic>>>> _listRefs(
    CollectionReference<Map<String, dynamic>> collection,
  ) async {
    final refs = <DocumentReference<Map<String, dynamic>>>[];
    DocumentSnapshot<Map<String, dynamic>>? last;
    while (true) {
      var query = collection.orderBy(FieldPath.documentId).limit(_pageSize);
      if (last != null) query = query.startAfterDocument(last);
      final page = await query.get(_server);
      refs.addAll(page.docs.map((d) => d.reference));
      if (page.docs.length < _pageSize) return refs;
      last = page.docs.last;
    }
  }
}

/// Collects writes and commits them in batches, waiting for the server to
/// acknowledge each batch.
class _BatchWriter {
  _BatchWriter(this._db) : _batch = _db.batch();

  static const int _maxOperations = 400;

  final FirebaseFirestore _db;
  WriteBatch _batch;
  int _pending = 0;

  Future<void> set(DocumentReference<Map<String, dynamic>> ref, Map<String, dynamic> data) {
    _batch.set(ref, data);
    return _afterOperation();
  }

  Future<void> delete(DocumentReference<Map<String, dynamic>> ref) {
    _batch.delete(ref);
    return _afterOperation();
  }

  Future<void> _afterOperation() async {
    _pending++;
    if (_pending >= _maxOperations) await flush();
  }

  Future<void> flush() async {
    if (_pending == 0) return;
    final batch = _batch;
    _batch = _db.batch();
    _pending = 0;
    await batch.commit().timeout(RestaurantDataRemoteDataSource._timeout);
  }
}
