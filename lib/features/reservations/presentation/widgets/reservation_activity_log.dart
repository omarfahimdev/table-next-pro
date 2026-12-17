import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/entities/reservation_log.dart';
import '../controllers/workspace_providers.dart';

/// Opens the activity log of [reservation] in a sheet (dialog on tablets).
Future<void> showReservationHistory(BuildContext context, Reservation reservation) {
  return showAdaptiveSheet<void>(
    context: context,
    builder: (_) => SheetScaffold(
      title: context.l10n.activityTitle,
      subtitle: reservation.customerName,
      body: ReservationActivityLog(reservationId: reservation.id),
    ),
  );
}

/// Who created, changed, deleted or restored a reservation, newest first.
class ReservationActivityLog extends ConsumerWidget {
  const ReservationActivityLog({super.key, required this.reservationId});

  final String reservationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(reservationLogProvider(reservationId));
    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => ErrorState(
        error: e,
        onRetry: () => ref.invalidate(reservationLogProvider(reservationId)),
      ),
      data: (entries) {
        if (entries.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(
              context.l10n.activityEmpty,
              style: context.text.bodyMedium?.copyWith(
                color: context.palette.textMuted,
              ),
            ),
          );
        }
        return Column(
          children: [
            for (var i = 0; i < entries.length; i++)
              _LogTile(entry: entries[i], isLast: i == entries.length - 1),
          ],
        );
      },
    );
  }
}

class _LogTile extends StatelessWidget {
  const _LogTile({required this.entry, required this.isLast});

  final ReservationLogEntry entry;
  final bool isLast;

  ({IconData icon, Color color}) _style(BuildContext context) {
    final palette = context.palette;
    return switch (entry.action) {
      ReservationLogAction.created => (
          icon: Icons.add_circle_rounded,
          color: palette.success,
        ),
      ReservationLogAction.updated => (
          icon: Icons.edit_rounded,
          color: palette.info,
        ),
      ReservationLogAction.statusChanged => (
          icon: Icons.sync_alt_rounded,
          color: palette.info,
        ),
      ReservationLogAction.deleted => (
          icon: Icons.delete_rounded,
          color: palette.danger,
        ),
      ReservationLogAction.restored => (
          icon: Icons.restore_rounded,
          color: palette.success,
        ),
    };
  }

  String _title(BuildContext context) {
    final l10n = context.l10n;
    final name = entry.byName.trim().isEmpty
        ? l10n.logUnknownUser
        : entry.byName.trim();
    return switch (entry.action) {
      ReservationLogAction.created => l10n.logCreatedBy(name),
      ReservationLogAction.updated => l10n.logUpdatedBy(name),
      ReservationLogAction.statusChanged => l10n.logStatusChangedBy(name),
      ReservationLogAction.deleted => l10n.logDeletedBy(name),
      ReservationLogAction.restored => l10n.logRestoredBy(name),
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = _style(context);
    final palette = context.palette;
    final at = entry.at;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: style.color.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(style.icon, size: 16, color: style.color),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: palette.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_title(context), style: context.text.titleSmall),
                  if (at != null)
                    Text(
                      '${Formatters.dateTime(at)} · ${Formatters.timeAgo(at)}',
                      style: context.text.bodySmall?.copyWith(
                        color: palette.textMuted,
                      ),
                    ),
                  for (final change in entry.changes)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        context.l10n.logChange(
                          _fieldLabel(context, change.field),
                          _value(context, change.field, change.from),
                          _value(context, change.field, change.to),
                        ),
                        style: context.text.bodySmall,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _fieldLabel(BuildContext context, ReservationField field) {
  final l10n = context.l10n;
  return switch (field) {
    ReservationField.guest => l10n.logFieldGuest,
    ReservationField.phone => l10n.logFieldPhone,
    ReservationField.partySize => l10n.logFieldPartySize,
    ReservationField.time => l10n.logFieldTime,
    ReservationField.duration => l10n.logFieldDuration,
    ReservationField.tables => l10n.logFieldTables,
    ReservationField.status => l10n.logFieldStatus,
    ReservationField.source => l10n.logFieldSource,
    ReservationField.occasion => l10n.logFieldOccasion,
    ReservationField.notes => l10n.logFieldNotes,
  };
}

/// Formats a raw logged value for the viewer's language.
String _value(BuildContext context, ReservationField field, String raw) {
  if (raw.isEmpty) return context.l10n.logEmptyValue;
  switch (field) {
    case ReservationField.time:
      final t = DateTime.tryParse(raw);
      return t == null ? raw : Formatters.dateTime(t.toLocal());
    case ReservationField.duration:
      final minutes = int.tryParse(raw);
      return minutes == null ? raw : Formatters.duration(Duration(minutes: minutes));
    case ReservationField.status:
      return ReservationStatus.values
              .where((s) => s.name == raw)
              .firstOrNull
              ?.label ??
          raw;
    case ReservationField.source:
      return ReservationSource.values
              .where((s) => s.name == raw)
              .firstOrNull
              ?.label ??
          raw;
    case ReservationField.occasion:
      return ReservationOccasion.values
              .where((o) => o.name == raw)
              .firstOrNull
              ?.label ??
          raw;
    case ReservationField.guest:
    case ReservationField.phone:
    case ReservationField.partySize:
    case ReservationField.tables:
    case ReservationField.notes:
      return raw;
  }
}
