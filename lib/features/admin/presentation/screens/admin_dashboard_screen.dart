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
import '../../../../core/widgets/dialogs.dart';
import '../../../auth/data/repositories/user_repository_impl.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../../business/domain/entities/business.dart';
import '../../data/admin_service.dart';
import '../widgets/reset_pin_dialog.dart';
import '../widgets/restaurant_access_sheet.dart';

/// Platform dashboard shown to a super admin. Lists every restaurant and
/// lets the admin create, suspend and open them.
class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(Business business) {
    ref.read(sessionControllerProvider.notifier).openRestaurant(business.id);
    context.go(AppRoutes.dashboard);
  }

  Future<void> _toggleActive(Business business, bool active) async {
    if (!active) {
      final ok = await showConfirmDialog(
        context,
        title: 'Suspend ${business.name}?',
        message:
            'Staff at this restaurant will not be able to unlock their device '
            'until it is enabled again. No data is deleted.',
        confirmLabel: 'Suspend',
        destructive: true,
      );
      if (!ok || !mounted) return;
    }
    try {
      await ref
          .read(adminServiceProvider)
          .setActive(business.id, active: active);
      if (mounted) {
        context.showSnack(
          active ? '${business.name} enabled' : '${business.name} suspended',
        );
      }
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _editAccess(Business business) async {
    final updated = await showRestaurantAccessSheet(
      context,
      business: business,
    );
    if (updated == null || !mounted) return;
    try {
      await ref.read(adminServiceProvider).updateAccess(updated);
      if (mounted) context.showSnack('Access updated for ${business.name}');
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _resetPin(Business business) async {
    final pin = await showResetOwnerPinDialog(
      context,
      restaurantName: business.name,
    );
    if (pin == null || !mounted) return;
    try {
      await ref
          .read(adminServiceProvider)
          .resetOwnerPin(business.id, newPin: pin);
      if (mounted) context.showSnack('Owner PIN updated');
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _changePin() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final pin = await showNewPinDialog(
      context,
      title: 'Change my PIN',
      message: 'This is the PIN you use to unlock this super admin device.',
      confirmLabel: 'Update PIN',
    );
    if (pin == null || !mounted) return;
    try {
      await ref.read(userRepositoryProvider).updateUser(user, newPin: pin);
      if (mounted) context.showSnack('Super admin PIN updated');
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _signOut() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Sign out of the platform?',
      message:
          'This device will be unlinked from your super admin account. '
          'You can sign in again with your username and PIN.',
      confirmLabel: 'Sign out',
      destructive: true,
    );
    if (ok) {
      await ref.read(sessionControllerProvider.notifier).deactivateDevice();
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final businesses = ref.watch(adminBusinessesProvider);
    final padding = context.pagePadding;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            padding.left,
            padding.top,
            padding.right,
            48,
          ),
          children: [
            MaxWidthBox(
              maxWidth: 980,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PageHeader(
                    title: 'Restaurants',
                    subtitle: user == null
                        ? 'Platform administration'
                        : 'Signed in as ${user.name} · Super Admin',
                    actions: [
                      IconButton.outlined(
                        tooltip: 'Change my PIN',
                        onPressed: _changePin,
                        icon: const Icon(Icons.pin_outlined),
                      ),
                      IconButton.filledTonal(
                        tooltip: 'Lock screen',
                        onPressed: () =>
                            ref.read(sessionControllerProvider.notifier).lock(),
                        icon: const Icon(Icons.lock_rounded),
                      ),
                      IconButton.outlined(
                        tooltip: 'Sign out',
                        onPressed: _signOut,
                        icon: const Icon(Icons.logout_rounded),
                      ),
                      FilledButton.icon(
                        onPressed: () =>
                            context.push(AppRoutes.adminNewRestaurant),
                        icon: const Icon(Icons.add_business_rounded),
                        label: const Text('New restaurant'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _search,
                    onChanged: (v) => setState(() => _query = v.trim()),
                    decoration: InputDecoration(
                      hintText: 'Search by name, phone or address',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear',
                              onPressed: () {
                                _search.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  businesses.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(AppSpacing.xxl),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, _) => _ErrorCard(
                      message: error.toString(),
                      onRetry: () => ref.invalidate(adminBusinessesProvider),
                    ),
                    data: (all) {
                      final filtered = all.where((b) {
                        if (_query.isEmpty) return true;
                        final q = _query.toLowerCase();
                        return b.name.toLowerCase().contains(q) ||
                            b.phone.toLowerCase().contains(q) ||
                            b.address.toLowerCase().contains(q);
                      }).toList();

                      if (all.isEmpty) {
                        return _EmptyCard(
                          onCreate: () =>
                              context.push(AppRoutes.adminNewRestaurant),
                        );
                      }

                      final active = all.where((b) => b.active).length;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '${all.length} restaurants · $active active'
                            '${filtered.length == all.length ? '' : ' · ${filtered.length} shown'}',
                            style: context.text.bodySmall?.copyWith(
                              color: context.palette.textMuted,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          if (filtered.isEmpty)
                            AppCard(
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Text(
                                  'No restaurant matches "$_query".',
                                  style: context.text.bodyMedium,
                                ),
                              ),
                            )
                          else
                            for (final business in filtered) ...[
                              _RestaurantTile(
                                business: business,
                                onOpen: () => _open(business),
                                onToggleActive: (value) =>
                                    _toggleActive(business, value),
                                onResetPin: () => _resetPin(business),
                                onEditAccess: () => _editAccess(business),
                              ),
                              const SizedBox(height: AppSpacing.md),
                            ],
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RestaurantTile extends StatelessWidget {
  const _RestaurantTile({
    required this.business,
    required this.onOpen,
    required this.onToggleActive,
    required this.onResetPin,
    required this.onEditAccess,
  });

  final Business business;
  final VoidCallback onOpen;
  final ValueChanged<bool> onToggleActive;
  final VoidCallback onResetPin;
  final VoidCallback onEditAccess;

  @override
  Widget build(BuildContext context) {
    final muted = context.palette.textMuted;
    return Material(
      color: context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.lgAll,
        side: BorderSide(color: context.palette.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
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
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            business.name,
                            style: context.text.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        StatusBadge(
                          label: business.active ? 'Active' : 'Suspended',
                          color: business.active
                              ? context.palette.success
                              : context.palette.danger,
                          dense: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if (business.phone.isNotEmpty) business.phone,
                        if (business.address.isNotEmpty) business.address,
                      ].join(' · '),
                      style: context.text.bodySmall?.copyWith(color: muted),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Layout ${business.ownerCanEditLayout ? 'on' : 'off'}'
                      ' · ${_limit(business.maxFloors, 'floor')}'
                      ' · Menu ${business.ownerCanManageMenu ? 'on' : 'off'}'
                      ' · ${_limit(business.maxCustomers, 'customer')}',
                      style: context.text.labelSmall?.copyWith(color: muted),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Switch(value: business.active, onChanged: onToggleActive),
              PopupMenuButton<String>(
                tooltip: 'More',
                onSelected: (value) {
                  switch (value) {
                    case 'open':
                      onOpen();
                    case 'access':
                      onEditAccess();
                    case 'reset':
                      onResetPin();
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'open',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.open_in_new_rounded),
                      title: Text('Open dashboard'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'access',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.tune_rounded),
                      title: Text('Access & limits'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'reset',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.pin_outlined),
                      title: Text('Reset owner PIN'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _limit(int value, String noun) => value == 0
    ? 'Unlimited $noun${noun.endsWith('s') ? '' : 's'}'
    : '$value $noun${value == 1 ? '' : 's'}';

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          children: [
            Icon(
              Icons.storefront_outlined,
              size: 48,
              color: context.palette.textMuted,
            ),
            const SizedBox(height: AppSpacing.md),
            Text('No restaurants yet', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Create the first restaurant and its owner account.',
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.palette.textMuted,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add_business_rounded),
              label: const Text('New restaurant'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Could not load restaurants', style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              message,
              style: context.text.bodySmall?.copyWith(
                color: context.palette.textMuted,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.tonalIcon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
