import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:table_next_pro/features/admin/domain/entities/restaurant_backup.dart';
import 'package:table_next_pro/features/admin/domain/entities/restaurant_data.dart';
import 'package:table_next_pro/features/admin/domain/services/backup_codec.dart';

BackupEnvelope _backup({String businessId = 'b1'}) => BackupEnvelope(
  sourceBusinessId: businessId,
  sourceBusinessName: 'Blue Door',
  exportedAt: DateTime.utc(2026, 12, 17, 3, 30),
  data: const BackupData({
    'customers': [
      BackupDocument(id: 'c1', data: {'name': 'Ayşe', 'visits': 3}),
    ],
    'reservations': [
      BackupDocument(
        id: 'r1',
        data: {'partySize': 4, 'rate': 1.0},
        children: {
          'logs': [
            BackupDocument(id: 'l1', data: {'action': 'created'}),
            BackupDocument(id: 'l2', data: {'action': 'updated'}),
          ],
        },
      ),
    ],
    'floors': [],
  }),
);

/// Rewrites one top-level field of a backup file.
Uint8List _tamper(Uint8List file, void Function(Map<String, dynamic>) edit) {
  final map = jsonDecode(utf8.decode(file)) as Map<String, dynamic>;
  edit(map);
  return Uint8List.fromList(utf8.encode(jsonEncode(map)));
}

BackupFailure _failureOf(Uint8List bytes) {
  try {
    BackupCodec.decode(bytes);
  } on BackupFormatException catch (e) {
    return e.failure;
  }
  fail('expected a BackupFormatException');
}

void main() {
  group('round trip', () {
    test('restores exactly what was written, including sub-collections', () {
      final decoded = BackupCodec.decode(BackupCodec.encode(_backup()));

      expect(decoded.sourceBusinessId, 'b1');
      expect(decoded.sourceBusinessName, 'Blue Door');
      expect(decoded.exportedAt, DateTime.utc(2026, 12, 17, 3, 30));

      final customer = decoded.data.documents('customers').single;
      expect(customer.id, 'c1');
      expect(customer.data['name'], 'Ayşe');

      final reservation = decoded.data.documents('reservations').single;
      expect(reservation.children['logs']!.map((d) => d.id), ['l1', 'l2']);
      expect(decoded.data.totalDocuments, 4);
    });

    test('counts per scope are top-level documents only', () {
      final counts = _backup().data.counts;
      expect(counts.of(DataScope.customers), 1);
      expect(counts.of(DataScope.reservations), 1);
      expect(counts.of(DataScope.floorPlan), 0);
      expect(counts.total, 2);
    });
  });

  group('rejects files it must not restore', () {
    test('text that is not JSON', () {
      expect(
        _failureOf(Uint8List.fromList(utf8.encode('hello'))),
        BackupFailure.notABackup,
      );
    });

    test('JSON of another kind', () {
      final bytes = _tamper(
        BackupCodec.encode(_backup()),
        (m) => m['kind'] = 'something.else',
      );
      expect(_failureOf(bytes), BackupFailure.notABackup);
    });

    test('a newer format version', () {
      final bytes = _tamper(
        BackupCodec.encode(_backup()),
        (m) => m['formatVersion'] = BackupCodec.formatVersion + 1,
      );
      expect(_failureOf(bytes), BackupFailure.newerVersion);
    });

    test('an edited payload (checksum mismatch)', () {
      final bytes = _tamper(
        BackupCodec.encode(_backup()),
        (m) => m['payload'] = (m['payload'] as String).replaceAll('Ay', 'Ev'),
      );
      expect(_failureOf(bytes), BackupFailure.corrupted);
    });

    test('a file larger than the limit', () {
      expect(
        _failureOf(Uint8List(BackupCodec.maxBytes + 1)),
        BackupFailure.tooLarge,
      );
    });

    test('a collection a restore is not allowed to write', () {
      final file = BackupCodec.encode(_backup());
      final bytes = _tamper(file, (m) {
        final payload = jsonDecode(m['payload'] as String) as Map;
        payload['users'] = [
          {'id': 'u1', 'data': {}},
        ];
        final text = jsonEncode(payload);
        m['payload'] = text;
        m['sha256'] = _sha(text);
        (m['counts'] as Map)['users'] = 1;
      });
      expect(_failureOf(bytes), BackupFailure.invalid);
    });

    test('an unsafe document id', () {
      final file = BackupCodec.encode(_backup());
      final bytes = _tamper(file, (m) {
        final payload = jsonDecode(m['payload'] as String) as Map;
        (payload['customers'] as List).first['id'] = '../../users/admin';
        final text = jsonEncode(payload);
        m['payload'] = text;
        m['sha256'] = _sha(text);
      });
      expect(_failureOf(bytes), BackupFailure.invalid);
    });
  });

  group('document ids', () {
    test('accepts normal ids and refuses path-like or reserved ones', () {
      expect(BackupCodec.isValidDocumentId('abc-123_X'), isTrue);
      expect(BackupCodec.isValidDocumentId('2026-12-17'), isTrue);
      expect(BackupCodec.isValidDocumentId(''), isFalse);
      expect(BackupCodec.isValidDocumentId('a/b'), isFalse);
      expect(BackupCodec.isValidDocumentId('..'), isFalse);
      expect(BackupCodec.isValidDocumentId('__name__'), isFalse);
    });
  });

  group('fileName', () {
    final at = DateTime(2026, 12, 17, 9, 5);

    test('is a safe slug with a timestamp', () {
      expect(
        BackupCodec.fileName('Blue Door & Grill!', at),
        'tablenext-backup-blue-door-grill-20261217-0905.json',
      );
    });

    test('keeps letters of any script', () {
      expect(
        BackupCodec.fileName('مطعم النخيل', at),
        'tablenext-backup-مطعم-النخيل-20261217-0905.json',
      );
    });

    test('falls back when the name has no usable characters', () {
      expect(
        BackupCodec.fileName('!!!', at),
        'tablenext-backup-restaurant-20261217-0905.json',
      );
    });
  });
}

String _sha(String text) => sha256.convert(utf8.encode(text)).toString();
