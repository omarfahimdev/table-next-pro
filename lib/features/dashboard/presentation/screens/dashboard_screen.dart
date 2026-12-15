import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../../billing/domain/entities/bill.dart';
import '../../../billing/presentation/controllers/billing_providers.dart';
import '../../../billing/presentation/widgets/new_bill_sheet.dart';
import '../../../customers/presentation/widgets/customer_form_sheet.dart';
import '../../../floor_plan/presentation/controllers/floor_providers.dart';
import '../../../floor_plan/presentation/controllers/table_status_provider.dart';
import '../../../reservations/domain/entities/reservation.dart';
import '../../../reservations/presentation/controllers/reservation_providers.dart';
import '../../../reservations/presentation/widgets/reservation_status_style.dart';
import '../../data/repositories/stats_repository_impl.dart';
import '../../domain/entities/daily_stats.dart';
import '../widgets/revenue_bar_chart.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  String _greeting(BuildContext context, DateTime now) {
    if (now.hour < 12) return context.l10n.goodMorning;
    if (now.hour < 17) return context.l10n.goodAfternoon;
    return context.l10n.goodEvening;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final business = ref.watch(currentBusinessProvider);
    final now = ref.watch(minuteTickerProvider).value ?? DateTime.now();
    final reservations = ref.watch(todayReservationsProvider).value ?? const <Reservation>[];
    final openBills = ref.watch(openBillsProvider).value ?? const <Bill>[];
    final weekly = ref.watch(weeklyStatsProvider).value ?? const <DailyStats>[];
    final tables = ref.watch(allTablesProvider).value ?? const [];
    final statuses = ref.watch(tableStatusesProvider);

    String money(num v) => business?.money(v) ?? v.toStringAsFixed(2);
    final today = weekly.isEmpty ? DailyStats(date: now) : weekly.last;
    final active = reservations.where((r) => r.status != ReservationStatus.cancelled).toList();
    final covers = active.fold<int>(0, (s, r) => s + r.partySize);
    final upcoming = reservations
        .where((r) =>
            (r.status == ReservationStatus.pending || r.status == ReservationStatus.confirmed) &&
            r.endAt.isAfter(now))
        .take(6)
        .toList();
    final occupied = statuses.values.where((s) => s.status == TableStatus.occupied).length;
    final openValue = openBills.fold<double>(0, (s, b) => s + b.totals.total);
    final weekRevenue = weekly.fold<double>(0, (s, d) => s + d.revenue);

    final kpis = [
      StatCard(
        icon: Icons.payments_rounded,
        label: context.l10n.todaySRevenue,
        value: money(today.revenue),
        footer: context.l10n.avg(context.l10n.billsCount(today.bills), money(today.averageBill)),
        onTap: () => context.go(AppRoutes.billing),
      ),
      StatCard(
        icon: Icons.event_available_rounded,
        label: context.l10n.reservationsToday,
        value: '${active.length}',
        footer: context.l10n.expected(context.l10n.coversCount(covers)),
        color: context.palette.info,
        onTap: () => context.go(AppRoutes.reservations),
      ),
      StatCard(
        icon: Icons.table_restaurant_rounded,
        label: context.l10n.tablesOccupied,
        value: '$occupied / ${tables.length}',
        footer: tables.isEmpty ? context.l10n.setUpYourFloorPlan : context.l10n.freeNow(tables.length - occupied),
        color: context.colors.secondary,
        onTap: () => context.go(AppRoutes.floor),
      ),
      StatCard(
        icon: Icons.receipt_long_rounded,
        label: context.l10n.openBills,
        value: '${openBills.length}',
        footer: '${money(openValue)} pending',
        color: context.palette.violet,
        onTap: () => context.go(AppRoutes.billing),
      ),
    ];

    final quickActions = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        FilledButton.icon(
          onPressed: () => context.go(AppRoutes.newReservation),
          icon: const Icon(Icons.event_available_rounded),
          label: Text(context.l10n.newReservation),
        ),
        FilledButton.tonalIcon(
          onPressed: () async {
            final id = await NewBillSheet.show(context);
            if (id != null && context.mounted) context.go(AppRoutes.bill(id));
          },
          icon: const Icon(Icons.point_of_sale_rounded),
          label: Text(context.l10n.newBill),
        ),
        OutlinedButton.icon(
          onPressed: () => CustomerFormSheet.show(context),
          icon: const Icon(Icons.person_add_alt_1_rounded),
          label: Text(context.l10n.addCustomer),
        ),
        OutlinedButton.icon(
          onPressed: () => context.go(AppRoutes.floor),
          icon: const Icon(Icons.grid_view_rounded),
          label: Text(context.l10n.liveFloor),
        ),
      ],
    );

    final chart = SectionCard(
      title: context.l10n.revenueLast7Days,
      subtitle: money(weekRevenue),
      icon: Icons.bar_chart_rounded,
      child: SizedBox(
        height: 220,
        child: weekly.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : RevenueBarChart(days: weekly, format: money),
      ),
    );

    final upcomingCard = SectionCard(
      title: context.l10n.upNext,
      subtitle: '${upcoming.length} arriving',
      icon: Icons.schedule_rounded,
      trailing: TextButton(
        onPressed: () => context.go(AppRoutes.reservations),
        child: Text(context.l10n.viewAll),
      ),
      child: upcoming.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: Text(
                context.l10n.noMoreArrivalsToday,
                style: context.text.bodyMedium?.copyWith(color: context.palette.textMuted),
              ),
            )
          : Column(
              children: [
                for (final r in upcoming)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    onTap: () => context.go(AppRoutes.reservation(r.id)),
                    leading: Container(
                      width: 56,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: r.status.color(context).withValues(alpha: 0.12),
                        borderRadius: AppRadius.mdAll,
                      ),
                      child: Text(
                        Formatters.time(r.startAt).replaceAll(' ', '\n'),
                        textAlign: TextAlign.center,
                        style: context.text.labelSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: r.status.color(context),
                        ),
                      ),
                    ),
                    title: Text(r.customerName, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(context.l10n.msg5(context.l10n.guestsCount(r.partySize), r.tablesLabel)),
                    trailing: r.isLate
                        ? StatusBadge(label: context.l10n.lateLabel, color: context.palette.danger, dense: true)
                        : StatusBadge(label: r.status.label, color: r.status.color(context), dense: true),
                  ),
              ],
            ),
    );

    final breakdown = SectionCard(
      title: context.l10n.todayAtAGlance,
      icon: Icons.insights_rounded,
      child: Column(
        children: [
          KeyValueRow(label: context.l10n.guestsServed, value: '${today.guests}'),
          KeyValueRow(label: context.l10n.discountsGiven, value: money(today.discounts)),
          KeyValueRow(label: context.l10n.vatCollected, value: money(today.tax)),
          const Divider(height: AppSpacing.lg),
          KeyValueRow(label: context.l10n.cash, value: money(today.payCash)),
          KeyValueRow(label: context.l10n.card, value: money(today.payCard)),
          KeyValueRow(label: context.l10n.mobileBanking, value: money(today.payMobile)),
          if (today.payOther > 0) KeyValueRow(label: context.l10n.other, value: money(today.payOther)),
          const Divider(height: AppSpacing.lg),
          KeyValueRow(
            label: context.l10n.cancellationsNoShows,
            value: '${today.cancellations} / ${today.noShows}',
            valueColor: today.noShows > 0 ? context.palette.danger : null,
          ),
          KeyValueRow(label: context.l10n.voidedBills, value: '${today.voids}'),
        ],
      ),
    );

    final padding = context.pagePadding;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsetsDirectional.fromSTEB(padding.left, padding.top, padding.right, 48),
          children: [
            MaxWidthBox(
              maxWidth: 1400,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PageHeader(
                    title: '${_greeting(context, now)}, ${user?.firstName ?? ''}',
                    subtitle: '${business?.name ?? ''} · ${Formatters.dayFull(now)}',
                  ).animate().fadeIn(duration: 300.ms),
                  const SizedBox(height: AppSpacing.lg),
                  quickActions,
                  const SizedBox(height: AppSpacing.xl),
                  LayoutBuilder(
                    builder: (context, c) {
                      final cols = c.maxWidth >= 1000 ? 4 : (c.maxWidth >= 520 ? 2 : 1);
                      final w = (c.maxWidth - AppSpacing.md * (cols - 1)) / cols;
                      return Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.md,
                        children: [
                          for (var i = 0; i < kpis.length; i++)
                            SizedBox(width: w, height: 168, child: kpis[i])
                                .animate(delay: (60 * i).ms)
                                .fadeIn(duration: 300.ms)
                                .slideY(begin: 0.08, end: 0),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (context.screenSize.width >= Breakpoints.twoPane)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(children: [chart, const SizedBox(height: AppSpacing.lg), breakdown]),
                        ),
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(flex: 2, child: upcomingCard),
                      ],
                    )
                  else ...[
                    upcomingCard,
                    const SizedBox(height: AppSpacing.lg),
                    chart,
                    const SizedBox(height: AppSpacing.lg),
                    breakdown,
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
