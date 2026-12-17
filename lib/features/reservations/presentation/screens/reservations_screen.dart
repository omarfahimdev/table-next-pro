import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/app_haptics.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../floor_plan/domain/entities/floor_element.dart';
import '../../../floor_plan/presentation/controllers/floor_providers.dart';
import '../../domain/entities/reservation.dart';
import '../controllers/reservation_providers.dart';
import '../controllers/workspace_providers.dart';
import '../widgets/workspace/reservation_list_pane.dart';
import '../widgets/workspace/workspace_floor_pane.dart';

/// Which half of the workspace is visible on single-pane layouts.
enum WorkspacePane { list, floor }

/// The home of the app: bookings on one side, the floor on the other.
///
/// * Wide windows (>= [Breakpoints.twoPane]) show both side by side, so
///   selecting a booking immediately shows its tables.
/// * Narrower windows show one at a time, switched by a segmented control;
///   selecting a booking moves to the floor with a way back.
class ReservationsScreen extends ConsumerStatefulWidget {
  const ReservationsScreen({super.key, this.initialPane});

  /// Pane to open on single-pane layouts (the legacy `/floor` link).
  final WorkspacePane? initialPane;

  @override
  ConsumerState<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends ConsumerState<ReservationsScreen> {
  late WorkspacePane _pane = widget.initialPane ?? WorkspacePane.list;

  @override
  void didUpdateWidget(covariant ReservationsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.initialPane;
    if (next != null && next != oldWidget.initialPane) _pane = next;
  }

  void _select(Reservation reservation, {required bool twoPane}) {
    final selection = ref.read(selectedReservationIdProvider.notifier);
    AppHaptics.selection();
    if (twoPane && ref.read(selectedReservationIdProvider) == reservation.id) {
      selection.clear();
      return;
    }
    selection.select(reservation.id);
    _revealOnFloor(reservation);
    if (!twoPane) setState(() => _pane = WorkspacePane.floor);
  }

  /// Switches to the floor that holds the booking's first table.
  void _revealOnFloor(Reservation reservation) {
    final tables = ref.read(allTablesProvider).value ?? const <FloorElement>[];
    for (final id in reservation.tableIds) {
      for (final table in tables) {
        if (table.id != id) continue;
        if (ref.read(activeFloorProvider)?.id != table.floorId) {
          ref.read(selectedFloorIdProvider.notifier).select(table.floorId);
        }
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return LayoutBuilder(
      builder: (context, constraints) {
        final twoPane = constraints.maxWidth >= Breakpoints.twoPane;
        void onSelect(Reservation r) => _select(r, twoPane: twoPane);

        return PopScope(
          // Back from the floor returns to the list instead of leaving.
          canPop: twoPane || _pane == WorkspacePane.list,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) setState(() => _pane = WorkspacePane.list);
          },
          child: Scaffold(
            floatingActionButton: context.isCompact && _pane == WorkspacePane.list
                ? FloatingActionButton.extended(
                    onPressed: () => context.go(
                      AppRoutes.newReservationWith(
                        date: ref.read(selectedReservationDateProvider),
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(context.l10n.book),
                  )
                : null,
            body: SafeArea(
              bottom: false,
              child: twoPane
                  ? _TwoPane(
                      width: constraints.maxWidth,
                      padding: padding,
                      onSelect: onSelect,
                    )
                  : _SinglePane(
                      pane: _pane,
                      padding: padding,
                      onSelect: onSelect,
                      onPaneChanged: (p) {
                        AppHaptics.selection();
                        setState(() => _pane = p);
                      },
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _TwoPane extends StatelessWidget {
  const _TwoPane({
    required this.width,
    required this.padding,
    required this.onSelect,
  });

  final double width;
  final EdgeInsets padding;
  final ValueChanged<Reservation> onSelect;

  @override
  Widget build(BuildContext context) {
    final listWidth = (width * 0.36).clamp(380.0, 460.0).toDouble();
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        padding.left,
        padding.top,
        padding.right,
        padding.bottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: listWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _WorkspaceTitle(),
                const SizedBox(height: AppSpacing.md),
                Expanded(child: ReservationListPane(onSelect: onSelect)),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xl),
          const Expanded(child: WorkspaceFloorPane(allowTimeline: true)),
        ],
      ),
    );
  }
}

class _SinglePane extends StatelessWidget {
  const _SinglePane({
    required this.pane,
    required this.padding,
    required this.onSelect,
    required this.onPaneChanged,
  });

  final WorkspacePane pane;
  final EdgeInsets padding;
  final ValueChanged<Reservation> onSelect;
  final ValueChanged<WorkspacePane> onPaneChanged;

  @override
  Widget build(BuildContext context) {
    final horizontal = EdgeInsets.symmetric(horizontal: padding.left);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: horizontal.add(EdgeInsets.only(top: padding.top)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _WorkspaceTitle(),
              const SizedBox(height: AppSpacing.md),
              SegmentedButton<WorkspacePane>(
                showSelectedIcon: false,
                expandedInsets: EdgeInsets.zero,
                segments: [
                  ButtonSegment(
                    value: WorkspacePane.list,
                    icon: const Icon(Icons.view_agenda_rounded),
                    label: Text(context.l10n.list),
                  ),
                  ButtonSegment(
                    value: WorkspacePane.floor,
                    icon: const Icon(Icons.table_restaurant_rounded),
                    label: Text(context.l10n.floor),
                  ),
                ],
                selected: {pane},
                onSelectionChanged: (s) => onPaneChanged(s.first),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: horizontal.add(EdgeInsets.only(bottom: padding.bottom)),
            child: AnimatedSwitcher(
              duration: context.motion(AppDurations.medium),
              child: pane == WorkspacePane.list
                  ? ReservationListPane(
                      key: const ValueKey('list'),
                      onSelect: onSelect,
                      bottomPadding: 96,
                    )
                  : WorkspaceFloorPane(
                      key: const ValueKey('floor'),
                      onBack: () => onPaneChanged(WorkspacePane.list),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Reservations - 12 bookings, 48 covers" for the chosen day.
class _WorkspaceTitle extends ConsumerWidget {
  const _WorkspaceTitle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = ref.watch(selectedReservationDateProvider);
    final list =
        ref.watch(reservationsForDayProvider(day)).value ??
        const <Reservation>[];
    final active = list.where(
      (r) => r.status != ReservationStatus.cancelled && !r.isDeleted,
    );
    final covers = active.fold<int>(0, (sum, r) => sum + r.partySize);
    return PageHeader(
      title: context.l10n.reservations,
      subtitle: context.l10n.msg9(
        context.l10n.bookingsCount(active.length),
        context.l10n.coversCount(covers),
      ),
    );
  }
}
