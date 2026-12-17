import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../core/theme/app_motion.dart';
import '../../../../../core/theme/app_tokens.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/state_views.dart';
import '../../../domain/entities/reservation.dart';
import '../../controllers/reservation_providers.dart';
import '../../controllers/workspace_providers.dart';
import '../date_strip.dart';
import 'reservation_list_tile.dart';

/// Whether [r] belongs in the list for [filter].
///
/// Deleted bookings stay visible (as inactive) under All and have their own
/// Deleted filter; they never count as upcoming, seated or finished.
bool reservationMatchesFilter(Reservation r, ReservationFilter filter) =>
    switch (filter) {
      ReservationFilter.all => true,
      ReservationFilter.upcoming =>
        !r.isDeleted &&
            (r.status == ReservationStatus.pending ||
                r.status == ReservationStatus.confirmed),
      ReservationFilter.seated =>
        !r.isDeleted && r.status == ReservationStatus.seated,
      ReservationFilter.finished => !r.isDeleted && r.status.isFinal,
      ReservationFilter.deleted => r.isDeleted,
    };

/// Day navigator, status filters and the grouped list of bookings.
class ReservationListPane extends ConsumerWidget {
  const ReservationListPane({
    super.key,
    required this.onSelect,
    this.bottomPadding = AppSpacing.xl,
  });

  /// Called when a booking is tapped.
  final ValueChanged<Reservation> onSelect;

  /// Extra space under the last row (room for a floating button).
  final double bottomPadding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = ref.watch(selectedReservationDateProvider);
    final filter = ref.watch(reservationListFilterProvider);
    final async = ref.watch(reservationsForDayProvider(day));
    final selectedId = ref.watch(selectedReservationIdProvider);
    ref.watch(minuteTickerProvider); // refreshes the "late" badges

    final all = async.value ?? const <Reservation>[];

    return LayoutBuilder(
      builder: (context, constraints) {
        // The 3-week strip is a luxury: drop it when vertical room is tight.
        final roomy = constraints.maxHeight >= 560;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DateStrip(
              selected: day,
              showStrip: roomy,
              onChanged: (d) =>
                  ref.read(selectedReservationDateProvider.notifier).set(d),
            ),
            const SizedBox(height: AppSpacing.md),
            _FilterChips(
              filter: filter,
              all: all,
              onChanged: (f) =>
                  ref.read(reservationListFilterProvider.notifier).set(f),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: async.when(
                skipLoadingOnReload: true,
                loading: () => const SkeletonList(
                  itemHeight: 80,
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                ),
                error: (e, _) => ErrorState(
                  error: e,
                  onRetry: () =>
                      ref.invalidate(reservationsForDayProvider(day)),
                ),
                data: (list) {
                  final filtered = list
                      .where((r) => reservationMatchesFilter(r, filter))
                      .toList();
                  if (filtered.isEmpty) {
                    return _EmptyList(day: day);
                  }
                  return _GroupedList(
                    reservations: filtered,
                    selectedId: selectedId,
                    onSelect: onSelect,
                    bottomPadding: bottomPadding,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.filter,
    required this.all,
    required this.onChanged,
  });

  final ReservationFilter filter;
  final List<Reservation> all;
  final ValueChanged<ReservationFilter> onChanged;

  String _label(BuildContext context, ReservationFilter f) => switch (f) {
        ReservationFilter.all => context.l10n.all,
        ReservationFilter.upcoming => context.l10n.filterUpcoming,
        ReservationFilter.seated => context.l10n.seated,
        ReservationFilter.finished => context.l10n.filterFinished,
        ReservationFilter.deleted => context.l10n.filterDeleted,
      };

  /// Deleted bookings are listed under All but not counted in it.
  int _count(ReservationFilter f) => f == ReservationFilter.all
      ? all.where((r) => !r.isDeleted).length
      : all.where((r) => reservationMatchesFilter(r, f)).length;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final f in ReservationFilter.values)
            // The Deleted chip appears only when there is something in it.
            if (f != ReservationFilter.deleted || _count(f) > 0 || filter == f)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
              child: ChoiceChip(
                label: Text('${_label(context, f)} (${_count(f)})'),
                selected: filter == f,
                onSelected: (_) => onChanged(f),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyList extends ConsumerWidget {
  const _EmptyList({required this.day});

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return EmptyState(
      compact: true,
      icon: Icons.event_busy_rounded,
      title: context.l10n.noReservations,
      message: context.l10n.nothingBookedForInThisView(
        Formatters.relativeDay(day).toLowerCase(),
      ),
      action: FilledButton.icon(
        onPressed: () => context.go(AppRoutes.newReservationWith(date: day)),
        icon: const Icon(Icons.add_rounded),
        label: Text(context.l10n.newReservation),
      ),
    );
  }
}

/// Bookings grouped under an hour header, built lazily.
class _GroupedList extends StatelessWidget {
  const _GroupedList({
    required this.reservations,
    required this.selectedId,
    required this.onSelect,
    required this.bottomPadding,
  });

  final List<Reservation> reservations;
  final String? selectedId;
  final ValueChanged<Reservation> onSelect;
  final double bottomPadding;

  /// Flattens the bookings into hour headers (`int`) and bookings.
  static List<Object> _rows(List<Reservation> sorted) {
    final rows = <Object>[];
    int? hour;
    for (final r in sorted) {
      if (r.startAt.hour != hour) {
        hour = r.startAt.hour;
        rows.add(hour);
      }
      rows.add(r);
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows(
      [...reservations]..sort((a, b) => a.startAt.compareTo(b.startAt)),
    );
    final animate = !context.reduceMotion;

    return ListView.builder(
      padding: EdgeInsets.only(bottom: bottomPadding),
      itemCount: rows.length,
      itemBuilder: (context, i) {
        final row = rows[i];
        if (row is int) {
          return Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.md,
              bottom: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Text(
                  Formatters.time(DateTime(2000, 1, 1, row)),
                  style: context.text.labelLarge?.copyWith(
                    color: context.palette.textMuted,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                const Expanded(child: Divider()),
              ],
            ),
          );
        }
        final r = row as Reservation;
        Widget tile = Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: ReservationListTile(
            key: ValueKey(r.id),
            reservation: r,
            selected: r.id == selectedId,
            onTap: () => onSelect(r),
          ),
        );
        if (animate && i < 10) {
          tile = tile
              .animate(delay: (30 * i).ms)
              .fadeIn(duration: 220.ms)
              .slideY(begin: 0.04, end: 0);
        }
        return tile;
      },
    );
  }
}
