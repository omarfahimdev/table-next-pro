import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import '../entities/restaurant_backup.dart';
import '../entities/restaurant_data.dart';

/// Why a file could not be read as a restaurant backup.
enum BackupFailure {
  /// Not JSON, or JSON that is not a TableNext backup.
  notABackup,

  /// Written by a newer version of the app than this one.
  newerVersion,

  /// The checksum or the document counts do not match: the file was edited,
  /// truncated or damaged.
  corrupted,

  /// Readable, but holds something a restore must never write.
  invalid,

  /// Larger than [BackupCodec.maxBytes].
  tooLarge,
}

final class BackupFormatException implements Exception {
  const BackupFormatException(this.failure, [this.detail]);

  final BackupFailure failure;

  /// Developer-facing detail (never shown to the user).
  final String? detail;

  @override
  String toString() => 'BackupFormatException($failure, $detail)';
}

/// Reads and writes the backup file format.
///
/// The file is one JSON object:
///
/// ```
/// {
///   "kind": "tablenext.restaurant-backup",
///   "formatVersion": 1,
///   "exportedAt": "2026-12-17T03:00:00.000Z",
///   "source": {"businessId": "...", "businessName": "..."},
///   "counts": {"reservations": 12, ...},   // top-level documents per collection
///   "sha256": "...",                       // of the exact [payload] string
///   "payload": "{...}"                     // JSON text of the documents
/// }
/// ```
///
/// The documents travel as a JSON *string* so the checksum is taken over exact
/// bytes. Hashing re-encoded JSON would not match across platforms, because
/// the web prints whole-number doubles differently from the Dart VM.
///
/// Staff accounts (and their PIN hashes) are deliberately not part of a
/// backup, and a restore can only ever write the collections of [DataScope].
abstract final class BackupCodec {
  static const String kind = 'tablenext.restaurant-backup';
  static const int formatVersion = 1;
  static const int maxBytes = 64 * 1024 * 1024;

  static Uint8List encode(BackupEnvelope backup) {
    final payload = jsonEncode({
      for (final entry in backup.data.collections.entries)
        entry.key: [for (final doc in entry.value) _docToJson(doc)],
    });
    final file = <String, Object?>{
      'kind': kind,
      'formatVersion': formatVersion,
      'exportedAt': backup.exportedAt.toUtc().toIso8601String(),
      'source': {
        'businessId': backup.sourceBusinessId,
        'businessName': backup.sourceBusinessName,
      },
      'counts': {
        for (final entry in backup.data.collections.entries)
          entry.key: entry.value.length,
      },
      'sha256': _hash(payload),
      'payload': payload,
    };
    return Uint8List.fromList(utf8.encode(jsonEncode(file)));
  }

  /// Parses and validates [bytes]. Throws [BackupFormatException].
  static BackupEnvelope decode(Uint8List bytes) {
    if (bytes.length > maxBytes) {
      throw const BackupFormatException(BackupFailure.tooLarge);
    }

    final Object? file;
    try {
      file = jsonDecode(utf8.decode(bytes));
    } on FormatException catch (e) {
      throw BackupFormatException(BackupFailure.notABackup, e.message);
    }
    if (file is! Map<String, dynamic> || file['kind'] != kind) {
      throw const BackupFormatException(BackupFailure.notABackup, 'kind');
    }

    final version = file['formatVersion'];
    if (version is! int || version < 1) {
      throw const BackupFormatException(BackupFailure.notABackup, 'version');
    }
    if (version > formatVersion) {
      throw BackupFormatException(
        BackupFailure.newerVersion,
        'file $version > app $formatVersion',
      );
    }

    final payload = file['payload'];
    final checksum = file['sha256'];
    if (payload is! String || checksum is! String) {
      throw const BackupFormatException(BackupFailure.notABackup, 'payload');
    }
    if (_hash(payload) != checksum) {
      throw const BackupFormatException(BackupFailure.corrupted, 'sha256');
    }

    final source = file['source'];
    final exportedAt = DateTime.tryParse('${file['exportedAt']}');
    if (source is! Map<String, dynamic> ||
        source['businessId'] is! String ||
        exportedAt == null) {
      throw const BackupFormatException(BackupFailure.invalid, 'header');
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(payload);
    } on FormatException catch (e) {
      throw BackupFormatException(BackupFailure.corrupted, e.message);
    }
    if (decoded is! Map<String, dynamic>) {
      throw const BackupFormatException(BackupFailure.invalid, 'payload type');
    }

    final allowed = DataScope.allCollections;
    final collections = <String, List<BackupDocument>>{};
    for (final entry in decoded.entries) {
      if (!allowed.contains(entry.key)) {
        throw BackupFormatException(
          BackupFailure.invalid,
          'unknown collection ${entry.key}',
        );
      }
      collections[entry.key] = _docsFromJson(
        entry.value,
        allowedChildren: DataScope.subcollectionsOf(entry.key),
      );
    }

    final counts = file['counts'];
    if (counts is! Map<String, dynamic>) {
      throw const BackupFormatException(BackupFailure.invalid, 'counts');
    }
    for (final entry in collections.entries) {
      if (counts[entry.key] != entry.value.length) {
        throw BackupFormatException(
          BackupFailure.corrupted,
          'count ${entry.key}',
        );
      }
    }

    return BackupEnvelope(
      sourceBusinessId: source['businessId'] as String,
      sourceBusinessName: '${source['businessName'] ?? ''}',
      exportedAt: exportedAt.toUtc(),
      data: BackupData(collections),
    );
  }

  /// Suggested file name, e.g. `tablenext-backup-blue-door-20261217-0930.json`.
  /// Only letters, digits and hyphens, so every file system accepts it.
  static String fileName(String restaurantName, DateTime at) {
    final slug = restaurantName
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    final short = (slug.length > 40 ? slug.substring(0, 40) : slug)
        .replaceAll(RegExp(r'-+$'), '');
    String two(int n) => n.toString().padLeft(2, '0');
    final stamp =
        '${at.year}${two(at.month)}${two(at.day)}-${two(at.hour)}${two(at.minute)}';
    return 'tablenext-backup-${short.isEmpty ? 'restaurant' : short}-$stamp.json';
  }

  /// Whether [id] is safe to use as a Firestore document id.
  static bool isValidDocumentId(String id) =>
      id.isNotEmpty &&
      utf8.encode(id).length <= 1500 &&
      !id.contains('/') &&
      id != '.' &&
      id != '..' &&
      !(id.startsWith('__') && id.endsWith('__'));

  static String _hash(String payload) =>
      sha256.convert(utf8.encode(payload)).toString();

  static Map<String, Object?> _docToJson(BackupDocument doc) => {
    'id': doc.id,
    'data': doc.data,
    if (doc.children.isNotEmpty)
      'children': {
        for (final entry in doc.children.entries)
          entry.key: [for (final child in entry.value) _docToJson(child)],
      },
  };

  static List<BackupDocument> _docsFromJson(
    Object? json, {
    required List<String> allowedChildren,
  }) {
    if (json is! List) {
      throw const BackupFormatException(BackupFailure.invalid, 'not a list');
    }
    final seen = <String>{};
    final docs = <BackupDocument>[];
    for (final item in json) {
      if (item is! Map<String, dynamic>) {
        throw const BackupFormatException(BackupFailure.invalid, 'document');
      }
      final id = item['id'];
      final data = item['data'];
      if (id is! String || !isValidDocumentId(id) || data is! Map) {
        throw BackupFormatException(BackupFailure.invalid, 'document id $id');
      }
      if (!seen.add(id)) {
        throw BackupFormatException(BackupFailure.invalid, 'duplicate $id');
      }

      final children = <String, List<BackupDocument>>{};
      final rawChildren = item['children'];
      if (rawChildren != null) {
        if (rawChildren is! Map<String, dynamic>) {
          throw const BackupFormatException(BackupFailure.invalid, 'children');
        }
        for (final entry in rawChildren.entries) {
          if (!allowedChildren.contains(entry.key)) {
            throw BackupFormatException(
              BackupFailure.invalid,
              'unknown sub-collection ${entry.key}',
            );
          }
          children[entry.key] = _docsFromJson(
            entry.value,
            allowedChildren: const [],
          );
        }
      }
      docs.add(
        BackupDocument(
          id: id,
          data: Map<String, Object?>.from(data),
          children: children,
        ),
      );
    }
    return docs;
  }
}
