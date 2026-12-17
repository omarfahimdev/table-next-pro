import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/reservation_log.dart';

/// Converts activity-log entries to and from their Firestore documents
/// (`reservations/{id}/logs/{logId}`). Written by hand: the shape is tiny and
/// the log is append-only, so it needs no generated model.
abstract final class ReservationLogMapper {
  static Map<String, dynamic> toMap({
    required ReservationLogAction action,
    required ReservationActor actor,
    List<ReservationChange> changes = const [],
    String note = '',
  }) =>
      <String, dynamic>{
        'action': action.name,
        'byId': actor.id,
        'byName': actor.name,
        'at': FieldValue.serverTimestamp(),
        'changes': [
          for (final c in changes)
            {'field': c.field.name, 'from': c.from, 'to': c.to},
        ],
        if (note.isNotEmpty) 'note': note,
      };

  static ReservationLogEntry fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    final at = data['at'];
    return ReservationLogEntry(
      id: doc.id,
      action: ReservationLogAction.values.firstWhere(
        (a) => a.name == data['action'],
        orElse: () => ReservationLogAction.updated,
      ),
      byId: data['byId'] as String? ?? '',
      byName: data['byName'] as String? ?? '',
      at: at is Timestamp ? at.toDate() : null,
      note: data['note'] as String? ?? '',
      changes: [
        for (final raw in (data['changes'] as List<dynamic>? ?? const []))
          if (raw is Map<dynamic, dynamic>) ..._change(raw),
      ],
    );
  }

  /// Skips a change whose field this version of the app does not know.
  static Iterable<ReservationChange> _change(Map<dynamic, dynamic> raw) sync* {
    final field = ReservationField.values
        .where((f) => f.name == raw['field'])
        .firstOrNull;
    if (field == null) return;
    yield ReservationChange(
      field: field,
      from: raw['from'] as String? ?? '',
      to: raw['to'] as String? ?? '',
    );
  }
}
