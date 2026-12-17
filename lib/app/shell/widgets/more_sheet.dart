import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../features/auth/presentation/controllers/session_controller.dart';
import '../nav_destinations.dart';

/// Phone "More" sheet: the account, lock, and the destinations that do not
/// fit in the bottom bar.
Future<void> showMoreSheet(
  BuildContext context,
  WidgetRef ref, {
  required int currentIndex,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (sheetContext) {
      final user = ref.read(currentUserProvider);
      final business = ref.read(currentBusinessProvider);
      return Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (user != null)
              ListTile(
                leading: InitialsAvatar(name: user.name),
                title: Text(user.name),
                subtitle: Text('${user.role.label} · ${business?.name ?? ''}'),
                trailing: FilledButton.tonalIcon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    ref.read(sessionControllerProvider.notifier).lock();
                  },
                  icon: const Icon(Icons.lock_rounded, size: 18),
                  label: Text(context.l10n.lock),
                ),
              ),
            const Divider(height: AppSpacing.xl),
            for (
              var i = NavDestination.primaryOnPhone;
              i < NavDestination.all.length;
              i++
            )
              ListTile(
                selected: i == currentIndex,
                leading: Icon(NavDestination.all[i].icon),
                title: Text(NavDestination.all[i].labelOf(context)),
                trailing: Icon(Icons.adaptive.arrow_forward),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  context.go(NavDestination.all[i].path);
                },
              ),
          ],
        ),
      );
    },
  );
}
