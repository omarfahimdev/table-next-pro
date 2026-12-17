import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/restaurant_data.dart';

/// Presentation details of a [DataScope].
extension DataScopeView on DataScope {
  IconData get icon => switch (this) {
    DataScope.reservations => Icons.event_note_rounded,
    DataScope.customers => Icons.people_alt_rounded,
    DataScope.floorPlan => Icons.table_restaurant_rounded,
    DataScope.menu => Icons.restaurant_menu_rounded,
    DataScope.bills => Icons.receipt_long_rounded,
    DataScope.statistics => Icons.bar_chart_rounded,
  };

  String label(BuildContext context) => switch (this) {
    DataScope.reservations => context.l10n.dataScopeReservations,
    DataScope.customers => context.l10n.dataScopeCustomers,
    DataScope.floorPlan => context.l10n.dataScopeFloorPlan,
    DataScope.menu => context.l10n.dataScopeMenu,
    DataScope.bills => context.l10n.dataScopeBills,
    DataScope.statistics => context.l10n.dataScopeStatistics,
  };

  String hint(BuildContext context) => switch (this) {
    DataScope.reservations => context.l10n.dataScopeReservationsHint,
    DataScope.customers => context.l10n.dataScopeCustomersHint,
    DataScope.floorPlan => context.l10n.dataScopeFloorPlanHint,
    DataScope.menu => context.l10n.dataScopeMenuHint,
    DataScope.bills => context.l10n.dataScopeBillsHint,
    DataScope.statistics => context.l10n.dataScopeStatisticsHint,
  };
}

extension DataTaskView on DataTask {
  String label(BuildContext context) => switch (this) {
    DataTask.checking => context.l10n.dataTaskChecking,
    DataTask.reading => context.l10n.dataTaskReading,
    DataTask.writing => context.l10n.dataTaskWriting,
    DataTask.deleting => context.l10n.dataTaskDeleting,
  };
}
