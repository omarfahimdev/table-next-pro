import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../features/business/domain/entities/business.dart';

/// Thin bar shown while a super admin is viewing a restaurant.
class AdminBanner extends StatelessWidget {
  const AdminBanner({
    super.key,
    required this.business,
    required this.onAllRestaurants,
  });

  final Business? business;
  final VoidCallback onAllRestaurants;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.primary,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.verified_user_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  business == null
                      ? context.l10n.superAdmin
                      : context.l10n.superAdminViewing(business!.name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: onAllRestaurants,
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                icon: const Icon(Icons.storefront_rounded, size: 18),
                label: Text(context.l10n.allRestaurants),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
