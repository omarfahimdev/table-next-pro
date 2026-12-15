import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/l10n/app_l10n.dart';

String _l10nbilling(AppLocalizations l) => l.billing;
String _l10ncustomers(AppLocalizations l) => l.customers;
String _l10ndashboard(AppLocalizations l) => l.dashboard;
String _l10nfloor(AppLocalizations l) => l.floor;
String _l10nmenu(AppLocalizations l) => l.menu;
String _l10nreservations(AppLocalizations l) => l.reservations;
String _l10nsettings(AppLocalizations l) => l.settings;

/// Primary navigation destinations (order is significant: the first
/// [primaryOnPhone] entries appear in the phone bottom bar).
class NavDestination {
  const NavDestination({
    required this._label,
    required this.path,
    required this.icon,
    required this.selectedIcon,
  });

  final String Function(AppLocalizations l10n) _label;

  /// Localized label for the current locale.
  String labelOf(BuildContext context) => _label(context.l10n);

  final String path;
  final IconData icon;
  final IconData selectedIcon;

  static const int primaryOnPhone = 4;

  static const List<NavDestination> all = [
    NavDestination(
      label: _l10ndashboard,
      path: AppRoutes.dashboard,
      icon: Icons.space_dashboard_outlined,
      selectedIcon: Icons.space_dashboard_rounded,
    ),
    NavDestination(
      label: _l10nfloor,
      path: AppRoutes.floor,
      icon: Icons.table_restaurant_outlined,
      selectedIcon: Icons.table_restaurant_rounded,
    ),
    NavDestination(
      label: _l10nreservations,
      path: AppRoutes.reservations,
      icon: Icons.event_note_outlined,
      selectedIcon: Icons.event_note_rounded,
    ),
    NavDestination(
      label: _l10nbilling,
      path: AppRoutes.billing,
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long_rounded,
    ),
    NavDestination(
      label: _l10ncustomers,
      path: AppRoutes.customers,
      icon: Icons.people_alt_outlined,
      selectedIcon: Icons.people_alt_rounded,
    ),
    NavDestination(
      label: _l10nmenu,
      path: AppRoutes.menu,
      icon: Icons.restaurant_menu_outlined,
      selectedIcon: Icons.restaurant_menu_rounded,
    ),
    NavDestination(
      label: _l10nsettings,
      path: AppRoutes.settings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  /// Index of the destination matching [location] (longest prefix match).
  static int indexOf(String location) {
    var best = 0;
    var bestLength = -1;
    for (var i = 0; i < all.length; i++) {
      final path = all[i].path;
      final matches = path == '/'
          ? location == '/'
          : location == path || location.startsWith('$path/');
      if (matches && path.length > bestLength) {
        best = i;
        bestLength = path.length;
      }
    }
    return best;
  }
}
