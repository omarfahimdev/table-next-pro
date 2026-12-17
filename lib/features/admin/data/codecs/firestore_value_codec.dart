import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

/// Converts Firestore document data to and from JSON-safe values.
///
/// Plain values pass through. Types JSON cannot carry become small tagged
/// maps `{"$t": "<type>", ...}`:
///
/// * `ts` – [Timestamp] (`s` seconds, `n` nanoseconds)
/// * `geo` – [GeoPoint]
/// * `ref` – [DocumentReference] (`path`)
/// * `bytes` – [Blob] (base64)
/// * `double` – NaN / ±Infinity
/// * `map` – a user map that itself has a `$t` key, wrapped so it can never
///   be mistaken for a tag
final class FirestoreValueCodec {
  const FirestoreValueCodec(this._db);

  final FirebaseFirestore _db;

  static const String _tag = r'$t';

  Map<String, Object?> encodeMap(Map<String, dynamic> data) => {
    for (final entry in data.entries) entry.key: encode(entry.value),
  };

  Map<String, dynamic> decodeMap(Map<String, Object?> data) => {
    for (final entry in data.entries) entry.key: decode(entry.value),
  };

  Object? encode(Object? value) {
    if (value == null || value is bool || value is String || value is int) {
      return value;
    }
    if (value is double) {
      if (value.isFinite) return value;
      return {_tag: 'double', 'v': value.toString()};
    }
    if (value is Timestamp) {
      return {_tag: 'ts', 's': value.seconds, 'n': value.nanoseconds};
    }
    if (value is GeoPoint) {
      return {_tag: 'geo', 'lat': value.latitude, 'lng': value.longitude};
    }
    if (value is DocumentReference) {
      return {_tag: 'ref', 'path': value.path};
    }
    if (value is Blob) {
      return {_tag: 'bytes', 'v': base64Encode(value.bytes)};
    }
    if (value is List) {
      return [for (final item in value) encode(item)];
    }
    if (value is Map) {
      final encoded = {
        for (final entry in value.entries) '${entry.key}': encode(entry.value),
      };
      return encoded.containsKey(_tag) ? {_tag: 'map', 'v': encoded} : encoded;
    }
    throw UnsupportedError('Cannot back up a ${value.runtimeType} value');
  }

  Object? decode(Object? value) {
    if (value is List) return [for (final item in value) decode(item)];
    if (value is! Map) return value;

    final tag = value[_tag];
    if (tag == null) {
      return {
        for (final entry in value.entries) '${entry.key}': decode(entry.value),
      };
    }
    return switch (tag) {
      'ts' => Timestamp(value['s'] as int, value['n'] as int),
      'geo' => GeoPoint(
        (value['lat'] as num).toDouble(),
        (value['lng'] as num).toDouble(),
      ),
      'ref' => _db.doc(value['path'] as String),
      'bytes' => Blob(base64Decode(value['v'] as String)),
      'double' => double.parse(value['v'] as String),
      'map' => decode(value['v']),
      _ => throw FormatException('Unknown value tag: $tag'),
    };
  }
}
