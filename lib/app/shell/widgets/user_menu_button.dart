import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../features/auth/presentation/controllers/session_controller.dart';

/// Avatar that opens the account menu: who is signed in, and lock.
class UserMenuButton extends ConsumerWidget {
  const UserMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final business = ref.watch(currentBusinessProvider);
    if (user == null) return const SizedBox.shrink();

    return PopupMenuButton<Object?>(
      tooltip: context.l10n.accountMenu,
      position: PopupMenuPosition.under,
      offset: const Offset(0, AppSpacing.sm),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
      itemBuilder: (menuContext) => [
        PopupMenuItem<Object?>(
          enabled: false,
          child: Row(
            children: [
              InitialsAvatar(name: user.name, size: 40),
              const SizedBox(width: AppSpacing.md),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      user.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall?.copyWith(
                        color: context.colors.onSurface,
                      ),
                    ),
                    Text(
                      '${user.role.label} · ${business?.name ?? ''}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall?.copyWith(
                        color: context.palette.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<Object?>(
          onTap: () => ref.read(sessionControllerProvider.notifier).lock(),
          child: ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.lock_rounded),
            title: Text(context.l10n.lockScreen),
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: InitialsAvatar(name: user.name, size: 38),
      ),
    );
  }
}
