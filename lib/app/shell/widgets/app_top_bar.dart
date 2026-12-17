import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../features/auth/presentation/controllers/session_controller.dart';
import '../nav_destinations.dart';
import 'user_menu_button.dart';

/// Navigation for tablets and desktops: brand, destinations, a global
/// "new reservation" shortcut and the account menu, in one slim bar.
///
/// It replaces the old left menu so the whole width below it belongs to the
/// work (bookings and floor, side by side).
class AppTopBar extends ConsumerWidget {
  const AppTopBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    this.useSafeArea = true,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// Pads for the status bar; false when a banner above already did.
  final bool useSafeArea;

  /// Fixed bar height (below the safe area).
  static const double height = 64;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final business = ref.watch(currentBusinessProvider);

    return Material(
      color: context.colors.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: context.palette.border)),
        ),
        child: SafeArea(
          bottom: false,
          top: useSafeArea,
          child: SizedBox(
            height: height,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final showName = width >= 1000;
                final showAllLabels = width >= 1100;
                final cta = width >= 900;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Row(
                    children: [
                      _Brand(
                        name: business?.name ?? AppConfig.appName,
                        showName: showName,
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (var i = 0;
                                    i < NavDestination.all.length;
                                    i++)
                                  Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      end: AppSpacing.xs,
                                    ),
                                    child: _TopNavItem(
                                      destination: NavDestination.all[i],
                                      selected: i == selectedIndex,
                                      showLabel: showAllLabels,
                                      onTap: () => onSelected(i),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      _NewReservationButton(extended: cta),
                      const SizedBox(width: AppSpacing.sm),
                      const UserMenuButton(),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.name, required this.showName});

  final String name;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppLogo(size: 36),
        if (showName) ...[
          const SizedBox(width: AppSpacing.md),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.titleMedium,
            ),
          ),
        ],
      ],
    );
  }
}

/// A destination pill. The selected one always shows its label; the others
/// show it only when the bar is wide enough, otherwise just the icon.
class _TopNavItem extends StatelessWidget {
  const _TopNavItem({
    required this.destination,
    required this.selected,
    required this.showLabel,
    required this.onTap,
  });

  final NavDestination destination;
  final bool selected;
  final bool showLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = destination.labelOf(context);
    final expanded = showLabel || selected;
    final color = selected ? context.colors.primary : context.palette.textMuted;

    final item = Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          onTap: onTap,
          child: AnimatedContainer(
            duration: context.motion(AppDurations.fast),
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: selected
                  ? context.colors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  selected ? destination.selectedIcon : destination.icon,
                  color: color,
                  size: 22,
                ),
                AnimatedSize(
                  duration: context.motion(AppDurations.medium),
                  curve: Curves.easeOutCubic,
                  alignment: AlignmentDirectional.centerStart,
                  child: expanded
                      ? Padding(
                          padding: const EdgeInsetsDirectional.only(
                            start: AppSpacing.sm,
                          ),
                          child: Text(
                            label,
                            maxLines: 1,
                            softWrap: false,
                            style: context.text.titleSmall?.copyWith(
                              color: selected
                                  ? context.colors.primary
                                  : context.colors.onSurface,
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // Icon-only pills need a tooltip; labelled ones already say it.
    return expanded ? item : Tooltip(message: label, child: item);
  }
}

/// Global shortcut: book a table from anywhere.
class _NewReservationButton extends StatelessWidget {
  const _NewReservationButton({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    void open() => context.go(AppRoutes.newReservation);
    final label = context.l10n.newReservation;
    if (extended) {
      return FilledButton.icon(
        onPressed: open,
        icon: const Icon(Icons.add_rounded),
        label: Text(label),
      );
    }
    return IconButton.filled(
      tooltip: label,
      onPressed: open,
      icon: const Icon(Icons.add_rounded),
    );
  }
}
