import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../core/theme/app_tokens.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/common_widgets.dart';
import '../../../domain/entities/reservation.dart';
import '../../../../auth/domain/entities/user_role.dart';
import '../../../../auth/presentation/controllers/session_controller.dart';
import '../../controllers/reservation_actions.dart';
import '../reservation_activity_log.dart';
import '../../controllers/workspace_providers.dart';
import '../reservation_status_style.dart';

/// Summary of the selected booking shown above the floor, with the actions
/// that matter while looking at its tables.
class SelectedReservationBar extends ConsumerWidget {
  const SelectedReservationBar({
    super.key,
    required this.reservation,
    this.onBack,
  });

  final Reservation reservation;

  /// Shown on single-pane layouts to return to the booking list.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = reservation;
    final primary = r.isDeleted ? null : primaryStatusAction(r.status);
    final canManage = ref.watch(
      hasPermissionProvider(Permission.manageReservations),
    );
    final clashes = ref.watch(
      selectedTableSlotsProvider.select(
        (slots) => slots.values.any((s) => s.clashes),
      ),
    );

    final info = _Info(reservation: r, clashes: clashes, onBack: onBack);
    final actions = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (primary != null)
          FilledButton.icon(
            onPressed: () => applyReservationStatus(context, ref, r, primary),
            icon: Icon(primary.icon, size: 18),
            label: Text(reservationActionLabel(primary)),
          ),
        if (r.isDeleted && canManage)
          FilledButton.icon(
            onPressed: () => restoreReservation(context, ref, r),
            icon: const Icon(Icons.restore_rounded, size: 18),
            label: Text(context.l10n.restore),
          ),
        const SizedBox(width: AppSpacing.xs),
        if (!r.isDeleted)
          IconButton.outlined(
            tooltip: context.l10n.edit,
            onPressed: () => context.go(AppRoutes.reservation(r.id)),
            icon: const Icon(Icons.edit_rounded, size: 20),
          ),
        IconButton.outlined(
          tooltip: context.l10n.history,
          onPressed: () => showReservationHistory(context, r),
          icon: const Icon(Icons.history_rounded, size: 20),
        ),
        IconButton(
          tooltip: context.l10n.clearSelection,
          onPressed: () =>
              ref.read(selectedReservationIdProvider.notifier).clear(),
          icon: const Icon(Icons.close_rounded),
        ),
      ],
    );

    return Material(
      color: Color.alphaBlend(
        context.colors.primary.withValues(alpha: 0.07),
        context.colors.surface,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.lgAll,
        side: BorderSide(
          color: context.colors.primary.withValues(alpha: 0.4),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 560) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  info,
                  const SizedBox(height: AppSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: actions,
                  ),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: info),
                const SizedBox(width: AppSpacing.md),
                actions,
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({
    required this.reservation,
    required this.clashes,
    required this.onBack,
  });

  final Reservation reservation;
  final bool clashes;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final r = reservation;
    final palette = context.palette;
    final noTable = r.tableIds.isEmpty && r.holdsTables;

    return Row(
      children: [
        if (onBack != null)
          IconButton(
            tooltip: context.l10n.backToList,
            onPressed: onBack,
            icon: Icon(Icons.adaptive.arrow_back),
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      r.customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  StatusBadge(
                    label: r.isDeleted
                        ? context.l10n.filterDeleted
                        : r.status.label,
                    color: r.isDeleted
                        ? palette.textMuted
                        : r.status.color(context),
                    dense: true,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: 2,
                children: [
                  _Fact(
                    icon: Icons.schedule_rounded,
                    text: Formatters.timeRange(r.startAt, r.endAt),
                  ),
                  _Fact(
                    icon: Icons.people_alt_rounded,
                    text: context.l10n.guestsCount(r.partySize),
                  ),
                  _Fact(
                    icon: Icons.table_restaurant_rounded,
                    text: r.tablesLabel,
                    color: noTable ? palette.warning : null,
                  ),
                  if (clashes)
                    _Fact(
                      icon: Icons.warning_amber_rounded,
                      text: context.l10n.slotClash,
                      color: palette.danger,
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text, this.color});

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tone = color ?? context.palette.textMuted;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: tone),
        const SizedBox(width: 4),
        Text(text, style: context.text.bodySmall?.copyWith(color: tone)),
      ],
    );
  }
}
