import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/restaurant_backup.dart';
import '../../domain/entities/restaurant_data.dart';
import 'data_scope_view.dart';

/// Body of the restore confirmation: what the backup holds and how it will
/// be applied. The chosen mode is written to [mode].
class RestoreOptions extends StatelessWidget {
  const RestoreOptions({
    super.key,
    required this.backup,
    required this.targetBusinessId,
    required this.targetBusinessName,
    required this.mode,
  });

  final BackupEnvelope backup;
  final String targetBusinessId;
  final String targetBusinessName;
  final ValueNotifier<RestoreMode> mode;

  @override
  Widget build(BuildContext context) {
    final counts = backup.data.counts;
    final differentRestaurant = backup.sourceBusinessId != targetBusinessId;
    final sourceName = backup.sourceBusinessName.isEmpty
        ? backup.sourceBusinessId
        : backup.sourceBusinessName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.dataRestoreFrom(
            sourceName,
            Formatters.dateTime(backup.exportedAt.toLocal()),
          ),
          style: context.text.titleSmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final scope in DataScope.values)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                Icon(scope.icon, size: 18, color: context.palette.textMuted),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(scope.label(context))),
                Text(
                  Formatters.number(counts.of(scope)),
                  style: context.text.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        if (differentRestaurant) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.palette.warning.withValues(alpha: 0.12),
              borderRadius: AppRadius.mdAll,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: context.palette.warning,
                  size: 20,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    context.l10n.dataRestoreDifferentRestaurant(
                      sourceName,
                      targetBusinessName,
                    ),
                    style: context.text.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        ValueListenableBuilder<RestoreMode>(
          valueListenable: mode,
          builder: (context, value, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<RestoreMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: RestoreMode.replace,
                    label: Text(context.l10n.dataRestoreModeReplace),
                  ),
                  ButtonSegment(
                    value: RestoreMode.merge,
                    label: Text(context.l10n.dataRestoreModeMerge),
                  ),
                ],
                selected: {value},
                onSelectionChanged: (s) => mode.value = s.first,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                value == RestoreMode.replace
                    ? context.l10n.dataRestoreModeReplaceHint
                    : context.l10n.dataRestoreModeMergeHint,
                style: context.text.bodySmall?.copyWith(
                  color: value == RestoreMode.replace
                      ? context.palette.danger
                      : context.palette.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
