import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../core/theme/app_motion.dart';
import '../../../../../core/theme/app_tokens.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/state_views.dart';
import '../../../../auth/domain/entities/user_role.dart';
import '../../../../auth/presentation/controllers/session_controller.dart';
import '../../../../floor_plan/domain/entities/floor_element.dart';
import '../../../../floor_plan/presentation/controllers/floor_providers.dart';
import '../../../../floor_plan/presentation/controllers/table_status_provider.dart';
import '../../../../floor_plan/presentation/widgets/floor_canvas.dart';
import '../../../../floor_plan/presentation/widgets/floor_element_views.dart';
import '../../../../floor_plan/presentation/widgets/floor_selector.dart';
import '../../../../floor_plan/presentation/widgets/table_details_panel.dart';
import '../../../domain/entities/reservation.dart';
import '../../../domain/services/table_slots.dart';
import '../../controllers/reservation_providers.dart';
import '../../controllers/workspace_providers.dart';
import '../reservation_timeline.dart';
import 'floor_legend.dart';
import 'selected_reservation_bar.dart';

enum _StageView { floor, timeline }

/// The right-hand side of the reservations workspace.
///
/// Shows the floor plan coloured for whatever is selected:
/// * a booking: its tables, the tables free for its time slot and the ones
///   already taken,
/// * nothing, today: the live status of every table,
/// * nothing, another day: which tables are booked that day.
///
/// On wide layouts a toggle swaps the floor for the day timeline.
class WorkspaceFloorPane extends ConsumerStatefulWidget {
  const WorkspaceFloorPane({super.key, this.allowTimeline = false, this.onBack});

  /// Offers the floor / timeline toggle (needs horizontal room).
  final bool allowTimeline;

  /// Returns to the booking list on single-pane layouts.
  final VoidCallback? onBack;

  @override
  ConsumerState<WorkspaceFloorPane> createState() => _WorkspaceFloorPaneState();
}

class _WorkspaceFloorPaneState extends ConsumerState<WorkspaceFloorPane> {
  _StageView _view = _StageView.floor;

  @override
  Widget build(BuildContext context) {
    final reservation = ref.watch(selectedReservationProvider);
    final view = widget.allowTimeline ? _view : _StageView.floor;
    final canEdit =
        ref.watch(hasPermissionProvider(Permission.editFloorPlan)) &&
        ref.watch(businessAccessProvider).canEditLayout;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Toolbar(
          showToggle: widget.allowTimeline,
          view: view,
          onViewChanged: (v) => setState(() => _view = v),
          canEdit: canEdit,
        ),
        const SizedBox(height: AppSpacing.sm),
        AnimatedSize(
          duration: context.motion(AppDurations.medium),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional.topStart,
          child: AnimatedSwitcher(
            duration: context.motion(AppDurations.medium),
            switchInCurve: Curves.easeOutCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SizeTransition(sizeFactor: animation, child: child),
            ),
            child: reservation == null
                ? const _HintStrip(key: ValueKey('hint'))
                : Padding(
                    key: ValueKey(reservation.id),
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: SelectedReservationBar(
                      reservation: reservation,
                      onBack: widget.onBack,
                    ),
                  ),
          ),
        ),
        Expanded(
          child: view == _StageView.floor
              ? _FloorStage(canEdit: canEdit)
              : const _TimelineStage(),
        ),
      ],
    );
  }
}

class _Toolbar extends ConsumerWidget {
  const _Toolbar({
    required this.showToggle,
    required this.view,
    required this.onViewChanged,
    required this.canEdit,
  });

  final bool showToggle;
  final _StageView view;
  final ValueChanged<_StageView> onViewChanged;
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trailing = canEdit
        ? OutlinedButton.icon(
            onPressed: () => context.push(AppRoutes.floorEditor),
            icon: const Icon(Icons.edit_location_alt_rounded),
            label: Text(context.l10n.editLayout),
          )
        : null;

    return Row(
      children: [
        if (showToggle)
          SegmentedButton<_StageView>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: _StageView.floor,
                icon: const Icon(Icons.table_restaurant_rounded),
                label: Text(context.l10n.floor),
              ),
              ButtonSegment(
                value: _StageView.timeline,
                icon: const Icon(Icons.view_timeline_rounded),
                label: Text(context.l10n.timeline),
              ),
            ],
            selected: {view},
            onSelectionChanged: (s) => onViewChanged(s.first),
          )
        else
          Text(context.l10n.liveFloor, style: context.text.titleMedium),
        const Spacer(),
        if (view == _StageView.floor) const _LiveSummary(),
        if (trailing != null) ...[
          const SizedBox(width: AppSpacing.sm),
          trailing,
        ],
      ],
    );
  }
}

/// "3 available · 1 reserved · 2 occupied" for today with nothing selected.
class _LiveSummary extends ConsumerWidget {
  const _LiveSummary();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isToday = DateUtilsX.isSameDay(
      ref.watch(selectedReservationDateProvider),
      DateTime.now(),
    );
    final hasSelection = ref.watch(selectedReservationIdProvider) != null;
    if (!isToday || hasSelection) return const SizedBox.shrink();

    final tables = ref.watch(allTablesProvider).value ?? const [];
    final statuses = ref.watch(tableStatusesProvider);
    var available = 0, reserved = 0, occupied = 0;
    for (final t in tables) {
      switch (statuses[t.id]?.status ?? TableStatus.available) {
        case TableStatus.available:
          available++;
        case TableStatus.reserved:
          reserved++;
        case TableStatus.occupied:
          occupied++;
      }
    }
    if (tables.isEmpty) return const SizedBox.shrink();
    return Flexible(
      child: Text(
        context.l10n.availableReservedOccupied(available, reserved, occupied),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.text.bodySmall?.copyWith(
          color: context.palette.textMuted,
        ),
      ),
    );
  }
}

class _HintStrip extends StatelessWidget {
  const _HintStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Icon(
            Icons.touch_app_rounded,
            size: 16,
            color: context.palette.textMuted,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              context.l10n.selectBookingHint,
              style: context.text.bodySmall?.copyWith(
                color: context.palette.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineStage extends ConsumerWidget {
  const _TimelineStage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = ref.watch(selectedReservationDateProvider);
    final list =
        ref.watch(reservationsForDayProvider(day)).value ??
        const <Reservation>[];
    final tables = ref.watch(allTablesProvider).value ?? const [];
    final business = ref.watch(currentBusinessProvider);

    if (tables.isEmpty) {
      return EmptyState(
        compact: true,
        icon: Icons.table_restaurant_rounded,
        title: context.l10n.noFloorPlanYet,
      );
    }
    return ReservationTimeline(
      day: day,
      tables: tables,
      reservations: list,
      startHour: business?.openingHour ?? 10,
      endHour: business?.closingHour ?? 23,
    );
  }
}

/// How the canvas is coloured.
enum _FloorMode { slot, live, day }

class _FloorStage extends ConsumerStatefulWidget {
  const _FloorStage({required this.canEdit});

  final bool canEdit;

  @override
  ConsumerState<_FloorStage> createState() => _FloorStageState();
}

class _FloorStageState extends ConsumerState<_FloorStage> {
  final _canvasKey = GlobalKey<FloorCanvasState>();
  String? _detailTableId;

  void _onTableTap(FloorElement table, {required bool inline}) {
    if (!table.isTable) return;
    if (inline) {
      setState(() => _detailTableId = table.id);
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SizedBox(
        height: MediaQuery.sizeOf(ctx).height * 0.75,
        child: TableDetailsPanel(table: table),
      ),
    );
  }

  TableVisual _slotVisual(
    BuildContext context,
    FloorElement table,
    Reservation reservation,
    Map<String, TableSlot> slots,
  ) {
    final palette = context.palette;
    final slot = slots[table.id];
    if (slot == null) return const TableVisual();
    final open = table.id == _detailTableId;
    return switch (slot.state) {
      TableSlotState.focused => TableVisual(
        accent: slot.clashes ? palette.danger : context.colors.primary,
        caption: Formatters.time((slot.other ?? reservation).startAt),
        selected: true,
        pulse: true,
      ),
      TableSlotState.suggested => TableVisual(
        accent: palette.info,
        caption: context.l10n.slotSuggested,
        selected: open,
      ),
      TableSlotState.free => TableVisual(
        accent: palette.tableAvailable,
        selected: open,
      ),
      TableSlotState.taken => TableVisual(
        accent: palette.tableUnavailable,
        caption: Formatters.time(slot.other!.startAt),
        selected: open,
      ),
    };
  }

  TableVisual _liveVisual(
    BuildContext context,
    FloorElement table,
    Map<String, TableLiveStatus> statuses,
    DateTime now,
  ) {
    final live = statuses[table.id];
    final status = live?.status ?? TableStatus.available;
    String? caption;
    if (live?.bill?.createdAt != null) {
      caption = Formatters.duration(now.difference(live!.bill!.createdAt!));
    } else if (live?.currentReservation != null) {
      caption = Formatters.time(live!.currentReservation!.startAt);
    } else if (live?.next != null) {
      caption = context.l10n.next(Formatters.time(live!.next!.startAt));
    }
    return TableVisual(
      accent: tableStatusColor(context, status),
      caption: caption,
      selected: table.id == _detailTableId,
    );
  }

  TableVisual _dayVisual(
    BuildContext context,
    FloorElement table,
    Map<String, Reservation> bookings,
  ) {
    final booking = bookings[table.id];
    return TableVisual(
      accent: booking == null
          ? context.palette.tableAvailable
          : context.palette.tableReserved,
      caption: booking == null ? null : Formatters.time(booking.startAt),
      selected: table.id == _detailTableId,
    );
  }

  List<LegendEntry> _legend(
    BuildContext context,
    _FloorMode mode,
    Reservation? reservation,
  ) {
    final l10n = context.l10n;
    final palette = context.palette;
    return switch (mode) {
      _FloorMode.slot => [
        LegendEntry(context.colors.primary, l10n.slotThisBooking),
        LegendEntry(palette.tableAvailable, l10n.slotFree),
        if (reservation != null && reservation.tableIds.isEmpty)
          LegendEntry(palette.info, l10n.slotSuggested),
        LegendEntry(palette.tableUnavailable, l10n.slotTaken),
      ],
      _FloorMode.live => [
        LegendEntry(palette.tableAvailable, l10n.available),
        LegendEntry(palette.tableReserved, l10n.reserved1h),
        LegendEntry(palette.tableOccupied, l10n.occupied),
      ],
      _FloorMode.day => [
        LegendEntry(palette.tableAvailable, l10n.available),
        LegendEntry(palette.tableReserved, l10n.slotBooked),
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final floorsAsync = ref.watch(floorsProvider);
    final elementsAsync = ref.watch(floorElementsProvider);
    final floor = ref.watch(activeFloorProvider);

    if (floorsAsync.isLoading && !floorsAsync.hasValue) {
      return const SkeletonGrid(
        itemCount: 4,
        minTileWidth: 300,
        tileHeight: 220,
      );
    }
    if (floorsAsync.hasError) {
      return ErrorState(
        error: floorsAsync.error!,
        onRetry: () => ref.invalidate(floorsProvider),
      );
    }
    if (floor == null) {
      return EmptyState(
        icon: Icons.table_restaurant_rounded,
        title: context.l10n.noFloorPlanYet,
        message: context.l10n.designYourDiningRoomAddTables,
        action: widget.canEdit
            ? FilledButton.icon(
                onPressed: () => context.push(AppRoutes.floorEditor),
                icon: const Icon(Icons.design_services_rounded),
                label: Text(context.l10n.openFloorEditor),
              )
            : null,
      );
    }

    final reservation = ref.watch(selectedReservationProvider);
    final slots = ref.watch(selectedTableSlotsProvider);
    final day = ref.watch(selectedReservationDateProvider);
    final isToday = DateUtilsX.isSameDay(day, DateTime.now());
    final mode = reservation != null
        ? _FloorMode.slot
        : (isToday ? _FloorMode.live : _FloorMode.day);
    final statuses = mode == _FloorMode.live
        ? ref.watch(tableStatusesProvider)
        : const <String, TableLiveStatus>{};
    final dayBookings = mode == _FloorMode.day
        ? ref.watch(dayTableBookingsProvider)
        : const <String, Reservation>{};

    final visibleFloorIds = floorsAsync.value?.map((f) => f.id).toSet();
    final elements = (elementsAsync.value ?? const <FloorElement>[])
        .where(
          (e) =>
              e.floorId == floor.id &&
              (visibleFloorIds == null || visibleFloorIds.contains(e.floorId)),
        )
        .toList();
    FloorElement? detailTable;
    for (final e in elements) {
      if (e.id == _detailTableId) detailTable = e;
    }
    final now = DateTime.now();

    return LayoutBuilder(
      builder: (context, constraints) {
        final inline = constraints.maxWidth >= 720;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FloorTabs(
              floors: floorsAsync.value ?? const [],
              selectedId: floor.id,
              onSelected: (f) {
                ref.read(selectedFloorIdProvider.notifier).select(f.id);
                setState(() => _detailTableId = null);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: ClipRRect(
                borderRadius: AppRadius.lgAll,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: context.palette.border),
                    borderRadius: AppRadius.lgAll,
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: FloorCanvas(
                          key: _canvasKey,
                          floor: floor,
                          elements: elements,
                          onElementTap: (t) =>
                              _onTableTap(t, inline: inline),
                          onBackgroundTap: () =>
                              setState(() => _detailTableId = null),
                          tableVisual: (t) => switch (mode) {
                            _FloorMode.slot => _slotVisual(
                              context,
                              t,
                              reservation!,
                              slots,
                            ),
                            _FloorMode.live => _liveVisual(
                              context,
                              t,
                              statuses,
                              now,
                            ),
                            _FloorMode.day => _dayVisual(
                              context,
                              t,
                              dayBookings,
                            ),
                          },
                        ),
                      ),
                      PositionedDirectional(
                        start: AppSpacing.md,
                        top: AppSpacing.md,
                        child: Material(
                          color: context.colors.surface,
                          elevation: 2,
                          borderRadius: AppRadius.mdAll,
                          child: IconButton(
                            tooltip: context.l10n.fitToScreen,
                            onPressed: () =>
                                _canvasKey.currentState?.fitToScreen(),
                            icon: const Icon(Icons.fit_screen_rounded),
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: AppSpacing.md,
                        bottom: AppSpacing.md,
                        child: FloorLegend(
                          entries: _legend(context, mode, reservation),
                        ),
                      ),
                      if (inline)
                        Positioned.fill(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            child: Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: SizedBox(
                                width: 320,
                                child: _DetailsOverlay(
                                  table: detailTable,
                                  onClose: () =>
                                      setState(() => _detailTableId = null),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Table details sliding in over the canvas, from the end edge.
class _DetailsOverlay extends StatelessWidget {
  const _DetailsOverlay({required this.table, required this.onClose});

  final FloorElement? table;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final from = Offset(rtl ? -0.08 : 0.08, 0);
    final t = table;
    return AnimatedSwitcher(
      duration: context.motion(AppDurations.medium),
      switchInCurve: Curves.easeOutCubic,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(begin: from, end: Offset.zero)
              .animate(animation),
          child: child,
        ),
      ),
      child: t == null
          ? const SizedBox.shrink(key: ValueKey('no-table'))
          : Card(
              key: ValueKey(t.id),
              margin: EdgeInsets.zero,
              elevation: 4,
              child: TableDetailsPanel(table: t, onClose: onClose),
            ),
    );
  }
}
