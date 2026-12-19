import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/shell/app_shell.dart';
import '../../app/splash_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/admin/presentation/screens/restaurant_data_screen.dart';
import '../../features/admin/presentation/screens/restaurant_settings_screen.dart';
import '../../features/auth/domain/entities/session_state.dart';
import '../../features/auth/presentation/controllers/session_controller.dart';
import '../../features/auth/presentation/screens/activation_screen.dart';
import '../../features/auth/presentation/screens/business_setup_screen.dart';
import '../../features/auth/presentation/screens/lock_screen.dart';
import '../../features/auth/presentation/screens/staff_screen.dart';
import '../../features/billing/presentation/screens/bill_screen.dart';
import '../../features/billing/presentation/screens/billing_screen.dart';
import '../../features/business/presentation/screens/business_profile_screen.dart';
import '../../features/customers/presentation/screens/customer_detail_screen.dart';
import '../../features/customers/presentation/screens/customers_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/floor_plan/presentation/screens/floor_editor_screen.dart';
import '../../features/menu/presentation/screens/menu_screen.dart';
import '../../features/reservations/presentation/screens/reservation_form_screen.dart';
import '../../features/reservations/presentation/screens/reservations_screen.dart';
import '../../features/settings/presentation/screens/logs_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import 'app_routes.dart';
import 'splash_gate.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);

/// Notifies GoRouter to re-run redirects when the session *kind* changes.
class _RouterRefresh extends ChangeNotifier {
  void refresh() => notifyListeners();
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final refresh = _RouterRefresh();
  ref.listen(
    sessionControllerProvider.select(
      (s) => (s.isLoading && !s.hasValue, s.hasError, s.value.runtimeType),
    ),
    (_, _) => refresh.refresh(),
  );
  // Starts the minimum-splash timer now and re-runs redirects when it ends.
  ref.listen(splashGateProvider, (_, _) => refresh.refresh());

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final session = ref.read(sessionControllerProvider);
      final location = state.matchedLocation;

      final splashElapsed = ref.read(splashGateProvider).hasValue;
      if (!session.hasValue || !splashElapsed) {
        return location == AppRoutes.splash ? null : AppRoutes.splash;
      }

      final value = session.requireValue;
      switch (value) {
        case SessionNeedsActivation():
          return AppRoutes.publicRoutes.contains(location)
              ? null
              : AppRoutes.activate;

        case SessionLocked():
          if (location == AppRoutes.lock) return null;
          return _lockUrl(_isAppRoute(location) ? state.uri.toString() : null);

        case SessionUnlocked():
          if (!_isAppRoute(location)) {
            final from = state.uri.queryParameters['from'];
            return (from != null && from.startsWith('/'))
                ? from
                : AppRoutes.home;
          }
          return null;

        case SessionAdminLocked():
          if (location == AppRoutes.lock) return null;
          final from = AppRoutes.isAdminRoute(location) || _isAppRoute(location)
              ? state.uri.toString()
              : null;
          return _lockUrl(from);

        case SessionAdminUnlocked(:final actingBusinessId):
          if (location == AppRoutes.lock) {
            final from = state.uri.queryParameters['from'];
            final fallback = actingBusinessId == null
                ? AppRoutes.admin
                : AppRoutes.home;
            return (from != null && from.startsWith('/')) ? from : fallback;
          }
          if (location == AppRoutes.splash) {
            return actingBusinessId == null
                ? AppRoutes.admin
                : AppRoutes.home;
          }
          if (AppRoutes.isAdminRoute(location)) return null;
          if (location == AppRoutes.activate) return AppRoutes.admin;
          if (actingBusinessId == null) return AppRoutes.admin;
          if (_isAppRoute(location)) return null;
          return AppRoutes.home;
      }
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.activate,
        builder: (context, state) => const ActivationScreen(),
      ),
      GoRoute(
        path: AppRoutes.admin,
        builder: (context, state) => const AdminDashboardScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) =>
                const BusinessSetupScreen(adminMode: true),
          ),
          GoRoute(
            path: 'restaurants/:id/settings',
            builder: (context, state) => RestaurantSettingsScreen(
              businessId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: 'restaurants/:id/data',
            builder: (context, state) =>
                RestaurantDataScreen(businessId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.lock,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: LockScreen()),
      ),
      GoRoute(
        path: AppRoutes.floorEditor,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const FloorEditorScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) =>
            AppShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: AppRoutes.dashboard,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DashboardScreen()),
          ),
          // The live floor lives in the reservations workspace now; keep the
          // old path working for links and the floor editor's "done" action.
          GoRoute(
            path: AppRoutes.floor,
            redirect: (context, state) =>
                '${AppRoutes.reservations}?view=floor',
          ),
          GoRoute(
            path: AppRoutes.reservations,
            pageBuilder: (context, state) => NoTransitionPage(
              child: ReservationsScreen(
                initialPane: state.uri.queryParameters['view'] == 'floor'
                    ? WorkspacePane.floor
                    : null,
              ),
            ),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) {
                  final q = state.uri.queryParameters;
                  return ReservationFormScreen(
                    initialTableId: q['table'],
                    initialDate: DateTime.tryParse(q['date'] ?? ''),
                    initialCustomerId: q['customer'],
                  );
                },
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) => ReservationFormScreen(
                  reservationId: state.pathParameters['id'],
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.customers,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: CustomersScreen()),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => CustomerDetailScreen(
                  customerId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.billing,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: BillingScreen()),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    BillScreen(billId: state.pathParameters['id']!),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.menu,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: MenuScreen()),
          ),
          GoRoute(
            path: AppRoutes.settings,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SettingsScreen()),
            routes: [
              GoRoute(
                path: 'business',
                builder: (context, state) => const BusinessProfileScreen(),
              ),
              GoRoute(
                path: 'staff',
                builder: (context, state) => const StaffScreen(),
              ),
              GoRoute(
                path: 'logs',
                parentNavigatorKey: rootNavigatorKey,
                builder: (context, state) => const LogsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}

bool _isAppRoute(String location) =>
    location != AppRoutes.splash &&
    location != AppRoutes.lock &&
    !AppRoutes.publicRoutes.contains(location) &&
    !AppRoutes.isAdminRoute(location);

String _lockUrl(String? from) => Uri(
  path: AppRoutes.lock,
  queryParameters: from == null ? null : {'from': from},
).toString();
