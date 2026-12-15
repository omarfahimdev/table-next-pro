import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_paths.dart';
import '../../../../core/data/firestore_guard.dart';
import '../../../../core/errors/app_exception.dart';
import '../models/business_model.dart';
import '../../../../core/l10n/app_l10n.dart';

class BusinessRemoteDataSource {
  BusinessRemoteDataSource(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection(FirestorePaths.businesses);

  Future<BusinessModel> fetch(String id) => FirestoreGuard.read(() async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) throw NotFoundException(appL10n.businessNotFound);
    return BusinessModel.fromJson(FirestoreGuard.withId(doc));
  });

  Stream<BusinessModel> watch(String id) => FirestoreGuard.stream(
    _col
        .doc(id)
        .snapshots()
        .where((d) => d.exists)
        .map((d) => BusinessModel.fromJson(FirestoreGuard.withId(d))),
  );

  /// All businesses, sorted by name. Used by the platform super admin.
  Future<List<BusinessModel>> fetchAll() => FirestoreGuard.read(() async {
    final snap = await _col.get();
    return _sorted(snap.docs);
  });

  /// All businesses, sorted by name. Used by the platform super admin.
  Stream<List<BusinessModel>> watchAll() =>
      FirestoreGuard.stream(_col.snapshots().map((s) => _sorted(s.docs)));

  List<BusinessModel> _sorted(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
  ) {
    final list = docs
        .map((d) => BusinessModel.fromJson(FirestoreGuard.withId(d)))
        .toList();
    list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return list;
  }

  /// Reserves a new document id without writing.
  String newId() => _col.doc().id;

  Future<void> patch(String id, Map<String, dynamic> data) =>
      FirestoreGuard.write(
        () => _col.doc(id).update(<String, dynamic>{
          ...data,
          FirestoreFields.updatedAt: FieldValue.serverTimestamp(),
        }),
      );

  Future<void> create(String id, BusinessModel model) => FirestoreGuard.write(
    () => _col.doc(id).set(FirestoreGuard.forCreate(model.toJson())),
  );

  Future<void> update(BusinessModel model) => FirestoreGuard.write(
    () => _col.doc(model.id).update(FirestoreGuard.forUpdate(model.toJson())),
  );
}
