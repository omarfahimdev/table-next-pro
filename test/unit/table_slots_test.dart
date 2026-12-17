import 'package:flutter_test/flutter_test.dart';
import 'package:table_next_pro/features/floor_plan/domain/entities/floor_element.dart';
import 'package:table_next_pro/features/floor_plan/domain/entities/floor_enums.dart';
import 'package:table_next_pro/features/reservations/domain/entities/reservation.dart';
import 'package:table_next_pro/features/reservations/domain/services/table_slots.dart';

FloorElement _table(String id, int seats) => FloorElement(
      id: id,
      floorId: 'f1',
      kind: ElementKind.table,
      label: id.toUpperCase(),
      seats: seats,
    );

Reservation _res(
  String id,
  DateTime start,
  List<String> tables, {
  int party = 2,
  ReservationStatus status = ReservationStatus.confirmed,
}) =>
    Reservation(
      id: id,
      customerId: 'c',
      customerName: 'Guest',
      customerPhone: '01700000000',
      partySize: party,
      startAt: start,
      durationMinutes: 90,
      tableIds: tables,
      status: status,
    );

void main() {
  final at7 = DateTime(2026, 1, 1, 19);
  final tables = [_table('t1', 2), _table('t2', 4), _table('t3', 6)];

  test('assigned tables are focused, an overlapping booking marks taken', () {
    final mine = _res('r1', at7, ['t1']);
    final other = _res('r2', at7.add(const Duration(minutes: 30)), ['t2']);
    final slots = TableSlots.compute(
      reservation: mine,
      dayReservations: [mine, other],
      tables: tables,
    );
    expect(slots['t1']!.state, TableSlotState.focused);
    expect(slots['t1']!.clashes, isFalse);
    expect(slots['t2']!.state, TableSlotState.taken);
    expect(slots['t2']!.other?.id, 'r2');
    expect(slots['t3']!.state, TableSlotState.free);
  });

  test('a booking that does not overlap leaves its table free', () {
    final mine = _res('r1', at7, ['t1']);
    final later = _res('r2', at7.add(const Duration(hours: 3)), ['t2']);
    final slots = TableSlots.compute(
      reservation: mine,
      dayReservations: [mine, later],
      tables: tables,
    );
    expect(slots['t2']!.state, TableSlotState.free);
  });

  test('a double-booked assigned table is focused and clashes', () {
    final mine = _res('r1', at7, ['t1']);
    final other = _res('r2', at7, ['t1']);
    final slots = TableSlots.compute(
      reservation: mine,
      dayReservations: [mine, other],
      tables: tables,
    );
    expect(slots['t1']!.state, TableSlotState.focused);
    expect(slots['t1']!.clashes, isTrue);
  });

  test('an unassigned booking gets the best-fitting free table suggested', () {
    final mine = _res('r1', at7, [], party: 3);
    final slots = TableSlots.compute(
      reservation: mine,
      dayReservations: [mine],
      tables: tables,
    );
    expect(slots['t2']!.state, TableSlotState.suggested);
    expect(slots['t1']!.state, TableSlotState.free);
  });

  test('cancelled bookings get no suggestions', () {
    final mine = _res('r1', at7, [],
        party: 3, status: ReservationStatus.cancelled);
    final slots = TableSlots.compute(
      reservation: mine,
      dayReservations: [mine],
      tables: tables,
    );
    expect(
      slots.values.where((s) => s.state == TableSlotState.suggested),
      isEmpty,
    );
  });
}
