import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../nav_destinations.dart';
import 'more_sheet.dart';

/// Phone navigation: the first [NavDestination.primaryOnPhone] destinations
/// plus a "More" entry that opens [showMoreSheet].
class AppBottomBar extends ConsumerWidget {
  const AppBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final primary = NavDestination.all
        .take(NavDestination.primaryOnPhone)
        .toList();
    final selected = selectedIndex < primary.length
        ? selectedIndex
        : primary.length;

    return NavigationBar(
      selectedIndex: selected,
      onDestinationSelected: (i) {
        if (i < primary.length) {
          onSelected(i);
        } else {
          showMoreSheet(context, ref, currentIndex: selectedIndex);
        }
      },
      destinations: [
        for (final d in primary)
          NavigationDestination(
            icon: Icon(d.icon),
            selectedIcon: Icon(d.selectedIcon),
            label: d.labelOf(context),
          ),
        NavigationDestination(
          icon: const Icon(Icons.grid_view_outlined),
          selectedIcon: const Icon(Icons.grid_view_rounded),
          label: context.l10n.more,
        ),
      ],
    );
  }
}
