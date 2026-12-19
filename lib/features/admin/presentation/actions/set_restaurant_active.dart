import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../business/domain/entities/business.dart';
import '../../data/admin_service.dart';

/// Enables or suspends [business], asking for confirmation before a suspend.
///
/// Shared by the restaurant list and the restaurant settings screen so both
/// behave identically. Reports success and failure itself; the caller only
/// needs to await it (e.g. to show a busy state).
Future<void> setRestaurantActive(
  BuildContext context,
  WidgetRef ref,
  Business business,
  bool active,
) async {
  if (!active) {
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.suspend(business.name),
      message: context.l10n.staffAtThisRestaurantWillNot,
      confirmLabel: context.l10n.suspend2,
      destructive: true,
    );
    if (!ok || !context.mounted) return;
  }
  try {
    await ref.read(adminServiceProvider).setActive(business.id, active: active);
    if (!context.mounted) return;
    context.showSnack(
      active
          ? context.l10n.restaurantEnabled(business.name)
          : context.l10n.restaurantSuspended(business.name),
    );
  } catch (e) {
    if (context.mounted) context.showError(e);
  }
}
