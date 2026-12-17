import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../core/theme/app_motion.dart';
import '../../../../../core/theme/app_tokens.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/common_widgets.dart';
import '../../../domain/entities/reservation.dart';
import '../../../../auth/domain/entities/user_role.dart';
import '../../../../auth/presentation/controllers/session_controller.dart';
import '../../controllers/reservation_actions.dart';
import '../reservation_activity_log.dart';
import '../reservation_status_style.dart';

/// One booking in the workspace list.
///
/// Tapping selects it (the floor then shows its tables); the selected tile
/// expands in place to reveal the quick actions.
class ReservationListTile extends ConsumerWidget {
  const ReservationListTile({
    super.key,
    required this.reservation,
    required this.selected,
    required this.onTap,
  });

  final Reservation reservation;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = reservation;
    final palette = context.palette;
    // A deleted booking reads as inactive: muted, struck through, no late badge.
    final statusColor = r.isDeleted ? palette.textMuted : r.status.color(context);
    final borderColor = selected
        ? context.colors.primary
        : (r.isLate && !r.isDeleted
            ? palette.danger.withValues(alpha: 0.6)
            : palette.border);

    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: context.motion(AppDurations.fast),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: selected
              ? Color.alphaBlend(
                  context.colors.primary.withValues(alpha: 0.06),
                  context.colors.surface,
                )
              : context.colors.surface,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: borderColor, width: selected ? 1.6 : 1),
        ),
        child: Opacity(
          opacity: r.isDeleted ? 0.72 : 1,
          child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: AppRadius.lgAll,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Summary(reservation: r, statusColor: statusColor),
                  AnimatedSize(
                    duration: context.motion(AppDurations.medium),
                    curve: Curves.easeOutCubic,
                    alignment: AlignmentDirectional.topStart,
                    child: selected
                        ? Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.md),
                            child: _QuickActions(reservation: r),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
        ),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.reservation, required this.statusColor});

  final Reservation reservation;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final r = reservation;
    final palette = context.palette;
    final noTable = r.tableIds.isEmpty && r.holdsTables;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 4,
          height: 40,
          decoration: BoxDecoration(
            color: statusColor,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        SizedBox(
          width: 62,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Formatters.time(r.startAt),
                style: context.text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                Formatters.duration(Duration(minutes: r.durationMinutes)),
                style: context.text.labelSmall?.copyWith(
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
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
                      style: context.text.titleSmall?.copyWith(
                        decoration:
                            r.isDeleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                  if (r.occasion != ReservationOccasion.none) ...[
                    const SizedBox(width: 6),
                    Tooltip(
                      message: r.occasion.label,
                      child: Icon(
                        Icons.celebration_rounded,
                        size: 16,
                        color: palette.violet,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: 2,
                children: [
                  _Meta(
                    icon: Icons.people_alt_rounded,
                    text: '${r.partySize}',
                  ),
                  _Meta(
                    icon: Icons.table_restaurant_rounded,
                    text: r.tablesLabel,
                    color: noTable ? palette.warning : null,
                  ),
                ],
              ),
              if (r.isDeleted && r.deletedAt != null) ...[
                const SizedBox(height: 4),
                Text(
                  context.l10n.deletedByOn(
                    r.deletedByName.trim().isEmpty
                        ? context.l10n.logUnknownUser
                        : r.deletedByName.trim(),
                    Formatters.dateTime(r.deletedAt!),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(
                    color: palette.danger,
                  ),
                ),
              ] else if (r.notes.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  r.notes,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(
                    color: palette.textMuted,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            StatusBadge(
              label: r.isDeleted ? context.l10n.filterDeleted : r.status.label,
              color: statusColor,
              dense: true,
            ),
            if (r.isLate && !r.isDeleted) ...[
              const SizedBox(height: 4),
              StatusBadge(
                label: context.l10n.lateLabel,
                color: palette.danger,
                dense: true,
              ),
            ],
          ],
        ),
      ],
    );
  }
}

enum _MenuAction { history, delete }

class _QuickActions extends ConsumerWidget {
  const _QuickActions({required this.reservation});

  final Reservation reservation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = reservation;
    final canManage = ref.watch(
      hasPermissionProvider(Permission.manageReservations),
    );

    if (r.isDeleted) {
      return Row(
        children: [
          if (canManage)
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: () => restoreReservation(context, ref, r),
                icon: const Icon(Icons.restore_rounded, size: 18),
                label: Text(context.l10n.restore),
              ),
            )
          else
            const Spacer(),
          const SizedBox(width: AppSpacing.sm),
          IconButton.outlined(
            tooltip: context.l10n.history,
            onPressed: () => showReservationHistory(context, r),
            icon: const Icon(Icons.history_rounded, size: 20),
          ),
        ],
      );
    }

    final primary = primaryStatusAction(r.status);
    final others = [
      for (final s in nextStatuses(r.status))
        if (s != primary) s,
    ];
    final canDelete = canManage && canDeleteReservation(r);

    return Row(
      children: [
        if (primary != null)
          Expanded(
            child: FilledButton.tonalIcon(
              onPressed: () => applyReservationStatus(context, ref, r, primary),
              icon: Icon(primary.icon, size: 18),
              label: Text(
                reservationActionLabel(primary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
        else
          const Spacer(),
        const SizedBox(width: AppSpacing.sm),
        IconButton.outlined(
          tooltip: context.l10n.edit,
          onPressed: () => context.go(AppRoutes.reservation(r.id)),
          icon: const Icon(Icons.edit_rounded, size: 20),
        ),
        IconButton.outlined(
          tooltip: context.l10n.callGuest,
          onPressed: () =>
              launchUrl(Uri(scheme: 'tel', path: r.customerPhone)),
          icon: const Icon(Icons.call_rounded, size: 20),
        ),
        PopupMenuButton<Object>(
          tooltip: context.l10n.more,
          icon: const Icon(Icons.more_vert_rounded),
          onSelected: (value) {
            if (value is ReservationStatus) {
              applyReservationStatus(context, ref, r, value);
            } else if (value == _MenuAction.history) {
              showReservationHistory(context, r);
            } else if (value == _MenuAction.delete) {
              deleteReservation(context, ref, r);
            }
          },
          itemBuilder: (_) => [
            for (final s in others)
              PopupMenuItem<Object>(
                value: s,
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(s.icon, color: s.color(context)),
                  title: Text(reservationActionLabel(s)),
                ),
              ),
            if (others.isNotEmpty) const PopupMenuDivider(),
            PopupMenuItem<Object>(
              value: _MenuAction.history,
              child: ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.history_rounded),
                title: Text(context.l10n.history),
              ),
            ),
            if (canDelete)
              PopupMenuItem<Object>(
                value: _MenuAction.delete,
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: context.palette.danger,
                  ),
                  title: Text(
                    context.l10n.delete2,
                    style: TextStyle(color: context.palette.danger),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text, this.color});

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
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall?.copyWith(color: tone),
          ),
        ),
      ],
    );
  }
}
