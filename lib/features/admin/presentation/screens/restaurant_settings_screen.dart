import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../../business/domain/entities/business.dart';
import '../../data/admin_service.dart';
import '../actions/set_restaurant_active.dart';
import '../widgets/reset_pin_dialog.dart';
import '../widgets/restaurant_access_sheet.dart';
import '../widgets/settings_group.dart';

/// Everything the super admin can configure for one restaurant, in one place.
///
/// Settings are grouped (status, access, security, data). To add a setting,
/// add a row to the matching group in [_SettingsBody]; to add a new area, add
/// a [SettingsGroup].
class RestaurantSettingsScreen extends ConsumerStatefulWidget {
  const RestaurantSettingsScreen({super.key, required this.businessId});

  final String businessId;

  @override
  ConsumerState<RestaurantSettingsScreen> createState() =>
      _RestaurantSettingsScreenState();
}

class _RestaurantSettingsScreenState
    extends ConsumerState<RestaurantSettingsScreen> {
  /// True while a change is being saved; rows are disabled so a second change
  /// cannot overlap the first.
  bool _busy = false;

  AdminService get _admin => ref.read(adminServiceProvider);

  Future<void> _run(Future<void> Function() task) async {
    setState(() => _busy = true);
    try {
      await task();
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _open(Business business) {
    ref.read(sessionControllerProvider.notifier).openRestaurant(business.id);
    context.go(AppRoutes.home);
  }

  Future<void> _setActive(Business business, bool active) async {
    setState(() => _busy = true);
    try {
      await setRestaurantActive(context, ref, business, active);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _editAccess(Business business) async {
    final updated = await showRestaurantAccessSheet(
      context,
      business: business,
    );
    if (updated == null || !mounted) return;
    await _run(() async {
      await _admin.updateAccess(updated);
      if (mounted) context.showSnack(context.l10n.accessUpdatedFor(business.name));
    });
  }

  Future<void> _resetPin(Business business) async {
    final pin = await showResetOwnerPinDialog(
      context,
      restaurantName: business.name,
    );
    if (pin == null || !mounted) return;
    await _run(() async {
      await _admin.resetOwnerPin(business.id, newPin: pin);
      if (mounted) context.showSnack(context.l10n.ownerPinUpdated);
    });
  }

  @override
  Widget build(BuildContext context) {
    final businesses = ref.watch(adminBusinessesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.restaurantSettingsTitle)),
      body: SafeArea(
        child: businesses.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ErrorState(
            error: e,
            onRetry: () => ref.invalidate(adminBusinessesProvider),
          ),
          data: (all) {
            final business = all
                .where((b) => b.id == widget.businessId)
                .firstOrNull;
            if (business == null) {
              return EmptyState(
                icon: Icons.storefront_outlined,
                title: context.l10n.theRequestedRecordWasNotFound,
              );
            }
            return _SettingsBody(
              business: business,
              busy: _busy,
              onOpen: () => _open(business),
              onSetActive: (value) => _setActive(business, value),
              onEditAccess: () => _editAccess(business),
              onResetPin: () => _resetPin(business),
              onData: () => context.push(
                AppRoutes.adminRestaurantData(business.id),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SettingsBody extends StatelessWidget {
  const _SettingsBody({
    required this.business,
    required this.busy,
    required this.onOpen,
    required this.onSetActive,
    required this.onEditAccess,
    required this.onResetPin,
    required this.onData,
  });

  final Business business;
  final bool busy;
  final VoidCallback onOpen;
  final ValueChanged<bool> onSetActive;
  final VoidCallback onEditAccess;
  final VoidCallback onResetPin;
  final VoidCallback onData;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: AppSpacing.xl);

    return ListView(
      padding: context.pagePadding.copyWith(bottom: AppSpacing.xxxl),
      children: [
        MaxWidthBox(
          maxWidth: 720,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _IdentityCard(business: business, onOpen: onOpen),
              gap,
              SettingsGroup(
                title: l10n.status,
                children: [
                  SettingsTile(
                    icon: Icons.power_settings_new_rounded,
                    title: l10n.settingsRestaurantActive,
                    subtitle: business.active
                        ? l10n.settingsActiveHint
                        : l10n.settingsSuspendedHint,
                    onTap: busy ? null : () => onSetActive(!business.active),
                    trailing: Switch.adaptive(
                      value: business.active,
                      onChanged: busy ? null : onSetActive,
                    ),
                  ),
                ],
              ),
              gap,
              SettingsGroup(
                title: l10n.accessLimits,
                action: TextButton.icon(
                  onPressed: busy ? null : onEditAccess,
                  icon: const Icon(Icons.edit_rounded, size: 16),
                  label: Text(l10n.edit),
                ),
                children: [
                  SettingsValueRow(
                    label: l10n.allowFloorPlanEditing,
                    value: _OnOff(business.ownerCanEditLayout),
                  ),
                  SettingsValueRow(
                    label: l10n.maximumFloors,
                    value: _Limit(business.maxFloors),
                  ),
                  SettingsValueRow(
                    label: l10n.allowMenuEditing,
                    value: _OnOff(business.ownerCanManageMenu),
                  ),
                  SettingsValueRow(
                    label: l10n.maxCategories,
                    value: _Limit(business.maxMenuCategories),
                  ),
                  SettingsValueRow(
                    label: l10n.maxItems,
                    value: _Limit(business.maxMenuItems),
                  ),
                  SettingsValueRow(
                    label: l10n.maximumCustomers,
                    value: _Limit(business.maxCustomers),
                  ),
                  SettingsValueRow(
                    label: l10n.showRebuildCustomerSearchIndex,
                    value: _OnOff(business.ownerCanRebuildCustomerIndex),
                  ),
                ],
              ),
              gap,
              SettingsGroup(
                title: l10n.security,
                children: [
                  SettingsTile(
                    icon: Icons.pin_outlined,
                    title: l10n.resetOwnerPin,
                    subtitle: l10n.settingsResetPinHint,
                    onTap: busy ? null : onResetPin,
                  ),
                ],
              ),
              gap,
              SettingsGroup(
                title: l10n.adminDataTitle,
                children: [
                  SettingsTile(
                    icon: Icons.storage_rounded,
                    title: l10n.adminDataTitle,
                    subtitle: l10n.settingsDataHint,
                    onTap: busy ? null : onData,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IdentityCard extends StatelessWidget {
  const _IdentityCard({required this.business, required this.onOpen});

  final Business business;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final contact = [
      if (business.phone.isNotEmpty) business.phone,
      if (business.address.isNotEmpty) business.address,
    ].join(' · ');

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: context.colors.primary.withValues(alpha: 0.12),
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(
                  Icons.storefront_rounded,
                  color: context.colors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      business.name,
                      style: context.text.titleLarge,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (contact.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        contact,
                        style: context.text.bodySmall?.copyWith(
                          color: context.palette.textMuted,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              AnimatedSwitcher(
                duration: AppDurations.fast,
                child: StatusBadge(
                  key: ValueKey(business.active),
                  label: business.active
                      ? context.l10n.active
                      : context.l10n.suspended,
                  color: business.active
                      ? context.palette.success
                      : context.palette.danger,
                  dense: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.tonalIcon(
            onPressed: onOpen,
            icon: const Icon(Icons.open_in_new_rounded),
            label: Text(context.l10n.openDashboard),
          ),
        ],
      ),
    );
  }
}

class _OnOff extends StatelessWidget {
  const _OnOff(this.value);

  final bool value;

  @override
  Widget build(BuildContext context) => StatusBadge(
    label: value ? context.l10n.settingsOn : context.l10n.settingsOff,
    color: value ? context.palette.success : context.palette.textMuted,
    dense: true,
  );
}

class _Limit extends StatelessWidget {
  const _Limit(this.value);

  /// 0 means unlimited.
  final int value;

  @override
  Widget build(BuildContext context) => Text(
    value == 0 ? context.l10n.unlimited : '$value',
    style: context.text.titleSmall,
  );
}
