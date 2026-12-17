import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/responsive/breakpoints.dart';
import '../../core/router/app_routes.dart';
import '../../core/utils/app_haptics.dart';
import '../../core/widgets/offline_banner.dart';
import '../../features/auth/presentation/controllers/session_controller.dart';
import 'nav_destinations.dart';
import 'widgets/admin_banner.dart';
import 'widgets/app_bottom_bar.dart';
import 'widgets/app_top_bar.dart';

/// Adaptive navigation chrome:
/// * phone  -> bottom [NavigationBar] with a "More" sheet,
/// * tablet and desktop -> a slim top bar ([AppTopBar]), which leaves the
///   full width below it to the screen (no side menu).
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  /// Current router location (passed by the ShellRoute builder).
  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = NavDestination.indexOf(location);
    final user = ref.watch(currentUserProvider);
    final business = ref.watch(currentBusinessProvider);
    final isSuperAdmin = user?.isSuperAdmin ?? false;
    final topBar = !context.isCompact;

    void go(int i) {
      if (i == index) return;
      AppHaptics.selection();
      context.go(NavDestination.all[i].path);
    }

    final banner = isSuperAdmin
        ? AdminBanner(
            business: business,
            onAllRestaurants: () {
              ref.read(sessionControllerProvider.notifier).closeRestaurant();
              context.go(AppRoutes.admin);
            },
          )
        : null;

    // The top bar already pads for the status bar, so screens below it
    // must not pad for it a second time.
    Widget content = Column(
      children: [
        const OfflineBanner(),
        Expanded(child: child),
      ],
    );
    if (topBar) {
      content = MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: content,
      );
    }

    return Scaffold(
      body: Column(
        children: [
          ?banner,
          if (topBar)
            AppTopBar(
              selectedIndex: index,
              onSelected: go,
              useSafeArea: banner == null,
            ),
          Expanded(child: content),
        ],
      ),
      bottomNavigationBar: topBar
          ? null
          : AppBottomBar(selectedIndex: index, onSelected: go),
    );
  }
}
