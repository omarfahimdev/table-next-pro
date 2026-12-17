import 'package:flutter_test/flutter_test.dart';
import 'package:table_next_pro/features/reservations/domain/entities/reservation.dart';
import 'package:table_next_pro/features/reservations/domain/entities/reservation_log.dart';
import 'package:table_next_pro/features/reservations/domain/services/reservation_diff.dart';
import 'package:table_next_pro/features/reservations/domain/services/table_availability.dart';

Reservation _res({
  String id = 'r1',
  DateTime? start,
  List<String> tables = const ['t1'],
  List<String> labels = const ['T1'],
  ReservationStatus status = ReservationStatus.confirmed,
  DateTime? deletedAt,
}) =>
    Reservation(
      id: id,
      customerId: 'c',
      customerName: 'Guest',
      customerPhone: '01700000000',
      partySize: 2,
      startAt: start ?? DateTime(2026, 1, 1, 19),
      durationMinutes: 90,
      tableIds: tables,
      tableLabels: labels,
      status: status,
      deletedAt: deletedAt,
    );

void main() {
  group('soft delete', () {
    test('a deleted booking is flagged and stops holding tables', () {
      final live = _res();
      final gone = _res(deletedAt: DateTime(2026, 1, 1, 12));
      expect(live.isDeleted, isFalse);
      expect(live.holdsTables, isTrue);
      expect(gone.isDeleted, isTrue);
      expect(gone.holdsTables, isFalse);
    });

    test('a deleted booking no longer blocks its tables', () {
      final start = DateTime(2026, 1, 1, 19);
      final end = start.add(const Duration(minutes: 90));
      final gone = _res(deletedAt: DateTime(2026, 1, 1, 12));

      expect(
        TableAvailability.conflicts(
          reservations: [gone],
          start: start,
          end: end,
        ),
        isEmpty,
      );
      expect(
        TableAvailability.conflicts(
          reservations: [_res()],
          start: start,
          end: end,
        ).keys,
        contains('t1'),
      );
    });
  });

  group('ReservationDiff', () {
    test('reports nothing when nothing changed', () {
      expect(ReservationDiff.between(_res(), _res()), isEmpty);
    });

    test('lists every changed field with its before and after', () {
      final before = _res();
      final after = before.copyWith(
        partySize: 4,
        tableIds: const ['t2'],
        tableLabels: const ['T2'],
        notes: 'window seat',
      );
      final changes = ReservationDiff.between(before, after);
      final byField = {for (final c in changes) c.field: c};

      expect(byField.keys, {
        ReservationField.partySize,
        ReservationField.tables,
        ReservationField.notes,
      });
      expect(byField[ReservationField.partySize]!.from, '2');
      expect(byField[ReservationField.partySize]!.to, '4');
      expect(byField[ReservationField.tables]!.from, 'T1');
      expect(byField[ReservationField.tables]!.to, 'T2');
    });

    test('a status-only edit yields a single status change', () {
      final changes = ReservationDiff.between(
        _res(),
        _res(status: ReservationStatus.seated),
      );
      expect(changes.map((c) => c.field), [ReservationField.status]);
    });
  });
}
