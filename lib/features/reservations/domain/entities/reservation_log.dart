/// What happened to a reservation, as recorded in its activity log.
enum ReservationLogAction { created, updated, statusChanged, deleted, restored }

/// The reservation fields whose changes are listed in the log.
enum ReservationField {
  guest,
  phone,
  partySize,
  time,
  duration,
  tables,
  status,
  source,
  occasion,
  notes,
}

/// One field that changed. Values are stored raw (an enum name, an ISO-8601
/// time, minutes, plain text) and formatted for the viewer's language when
/// they are shown, so the log reads correctly in every locale.
final class ReservationChange {
  const ReservationChange({
    required this.field,
    required this.from,
    required this.to,
  });

  final ReservationField field;
  final String from;
  final String to;
}

/// An immutable line of a reservation's history.
final class ReservationLogEntry {
  const ReservationLogEntry({
    required this.id,
    required this.action,
    required this.byId,
    required this.byName,
    required this.at,
    this.changes = const [],
    this.note = '',
  });

  final String id;
  final ReservationLogAction action;
  final String byId;
  final String byName;

  /// Server time of the action; null for a moment while a local write waits
  /// for the server to stamp it.
  final DateTime? at;
  final List<ReservationChange> changes;

  /// Free text, e.g. which tables could not be restored.
  final String note;
}

/// The signed-in staff member performing an action.
final class ReservationActor {
  const ReservationActor({required this.id, required this.name});

  static const ReservationActor unknown = ReservationActor(id: '', name: '');

  final String id;
  final String name;
}
