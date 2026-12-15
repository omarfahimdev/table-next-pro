import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/services/device_settings.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/locale_controller.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../auth/domain/entities/user_role.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../../auth/presentation/widgets/staff_form_sheet.dart';
import '../../../customers/data/repositories/customer_repository_impl.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final business = ref.watch(currentBusinessProvider);
    final themeMode = ref.watch(themeControllerProvider);
    final autoLock = ref.watch(autoLockMinutesProvider);
    final access = ref.watch(businessAccessProvider);
    bool can(Permission p) => user?.can(p) ?? false;
    final padding = context.pagePadding;

    Widget tile({
      required IconData icon,
      required String title,
      String? subtitle,
      VoidCallback? onTap,
      Widget? trailing,
      Color? color,
    }) => ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (color ?? context.colors.primary).withValues(alpha: 0.1),
          borderRadius: AppRadius.smAll,
        ),
        child: Icon(icon, color: color ?? context.colors.primary, size: 20),
      ),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle),
      trailing:
          trailing ??
          (onTap == null ? null : const Icon(Icons.chevron_right_rounded)),
      onTap: onTap,
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsetsDirectional.fromSTEB(
            padding.left,
            padding.top,
            padding.right,
            48,
          ),
          children: [
            MaxWidthBox(
              maxWidth: 820,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PageHeader(title: context.l10n.settings),
                  const SizedBox(height: AppSpacing.lg),
                  if (user != null)
                    AppCard(
                      child: Row(
                        children: [
                          InitialsAvatar(name: user.name, size: 56),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(user.name, style: context.text.titleLarge),
                                Text(
                                  '@${user.username} · ${user.role.label} · ${business?.name ?? ''}',
                                  style: context.text.bodySmall?.copyWith(
                                    color: context.palette.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () =>
                                StaffFormSheet.show(context, user: user),
                            icon: const Icon(Icons.pin_outlined, size: 18),
                            label: Text(context.l10n.changePin),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: AppSpacing.lg),
                  _Section(
                    title: context.l10n.appearance,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: SegmentedButton<ThemeMode>(
                          segments: [
                            ButtonSegment(
                              value: ThemeMode.system,
                              icon: const Icon(Icons.brightness_auto_rounded),
                              label: Text(context.l10n.system),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              icon: const Icon(Icons.light_mode_rounded),
                              label: Text(context.l10n.light),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              icon: const Icon(Icons.dark_mode_rounded),
                              label: Text(context.l10n.dark),
                            ),
                          ],
                          selected: {themeMode},
                          onSelectionChanged: (s) => ref
                              .read(themeControllerProvider.notifier)
                              .setMode(s.first),
                        ),
                      ),
                    ],
                  ),
                  _Section(
                    title: context.l10n.languageSection,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: DropdownButtonFormField<String?>(
                          initialValue: ref
                              .watch(localeControllerProvider)
                              ?.languageCode,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.language_rounded),
                            helperText: context.l10n.languageSectionHint,
                          ),
                          items: [
                            DropdownMenuItem<String?>(
                              value: null,
                              child: Text(context.l10n.languageFollowDevice),
                            ),
                            for (final l in AppLocales.supported)
                              DropdownMenuItem<String?>(
                                value: l.languageCode,
                                child: Text(
                                  AppLocales.nativeNames[l.languageCode]!,
                                ),
                              ),
                          ],
                          onChanged: (code) => ref
                              .read(localeControllerProvider.notifier)
                              .setLocale(code == null ? null : Locale(code)),
                        ),
                      ),
                    ],
                  ),
                  _Section(
                    title: context.l10n.security,
                    children: [
                      tile(
                        icon: Icons.timer_outlined,
                        title: context.l10n.autoLock,
                        subtitle:
                            context.l10n.lockTheAppAfterInactivityOn,
                        trailing: DropdownButton<int>(
                          value: autoLock,
                          underline: const SizedBox.shrink(),
                          borderRadius: AppRadius.mdAll,
                          items: [
                            for (final m in AutoLockMinutes.options)
                              DropdownMenuItem(
                                value: m,
                                child: Text(m == 0 ? context.l10n.never : context.l10n.minutesShort(m)),
                              ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              ref.read(autoLockMinutesProvider.notifier).set(v);
                            }
                          },
                        ),
                      ),
                      tile(
                        icon: Icons.lock_rounded,
                        title: context.l10n.lockNow,
                        subtitle: context.l10n.handTheDeviceToAnotherStaff,
                        onTap: () =>
                            ref.read(sessionControllerProvider.notifier).lock(),
                      ),
                    ],
                  ),
                  if (can(Permission.manageBusiness) ||
                      can(Permission.manageStaff) ||
                      can(Permission.editFloorPlan))
                    _Section(
                      title: context.l10n.restaurant,
                      children: [
                        if (can(Permission.manageBusiness))
                          tile(
                            icon: Icons.storefront_rounded,
                            title: context.l10n.restaurantProfile,
                            subtitle:
                                context.l10n.nameAddressVatServiceChargeHours,
                            onTap: () => context.go(AppRoutes.businessProfile),
                          ),
                        if (can(Permission.manageStaff))
                          tile(
                            icon: Icons.badge_rounded,
                            title: context.l10n.staffPins,
                            subtitle: context.l10n.addStaffRolesAndLockScreen,
                            onTap: () => context.go(AppRoutes.staff),
                          ),
                        if (can(Permission.editFloorPlan) &&
                            access.canEditLayout)
                          tile(
                            icon: Icons.design_services_rounded,
                            title: context.l10n.floorPlanEditor,
                            subtitle: context.l10n.tablesChairsKitchenBarRegister,
                            onTap: () => context.push(AppRoutes.floorEditor),
                          ),
                        tile(
                          icon: Icons.restaurant_menu_rounded,
                          title: context.l10n.menu,
                          subtitle: context.l10n.categoriesItemsAndPrices,
                          onTap: () => context.go(AppRoutes.menu),
                        ),
                      ],
                    ),
                  _Section(
                    title: context.l10n.device,
                    children: [
                      tile(
                        icon: Icons.fingerprint_rounded,
                        title: context.l10n.businessId,
                        subtitle: business?.id ?? '—',
                        color: context.palette.info,
                        trailing: IconButton(
                          tooltip: context.l10n.copy,
                          icon: const Icon(Icons.copy_rounded),
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: business?.id ?? ''),
                            );
                            context.showSnack(context.l10n.businessIdCopied);
                          },
                        ),
                      ),
                      if (can(Permission.manageBusiness) &&
                          access.canRebuildCustomerIndex)
                        tile(
                          icon: Icons.manage_search_rounded,
                          title: context.l10n.rebuildCustomerSearchIndex,
                          subtitle: context.l10n.runOnceAfterImportingCustomersFrom,
                          color: context.palette.warning,
                          onTap: () => _runBackfill(context, ref),
                        ),
                      if (can(Permission.viewLogs))
                        tile(
                          icon: Icons.bug_report_rounded,
                          title: context.l10n.diagnosticsLogs,
                          color: context.palette.violet,
                          onTap: () => context.go(AppRoutes.logs),
                        ),
                      if (can(Permission.manageBusiness))
                        tile(
                          icon: Icons.link_off_rounded,
                          title: context.l10n.deactivateThisDevice,
                          subtitle:
                              context.l10n.unlinkFromBusiness(
                                business?.name ?? context.l10n.thisBusiness,
                              ),
                          color: context.palette.danger,
                          onTap: () async {
                            final ok = await showConfirmDialog(
                              context,
                              title: context.l10n.deactivateDevice,
                              message: context.l10n.thisDeviceWillBeUnlinkedA,
                              confirmLabel: context.l10n.deactivate,
                              destructive: true,
                            );
                            if (ok) {
                              await ref
                                  .read(sessionControllerProvider.notifier)
                                  .deactivateDevice();
                            }
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Center(
                    child: Text(
                      '${AppConfig.appName} v${AppConfig.appVersion}',
                      style: context.text.labelSmall?.copyWith(
                        color: context.palette.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _runBackfill(BuildContext context, WidgetRef ref) async {
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.rebuildSearchIndex,
      message:
          context.l10n.everyCustomerDocumentIsReadOnce,
      confirmLabel: context.l10n.runNow,
    );
    if (!ok || !context.mounted) return;
    final progress = ValueNotifier<String>(context.l10n.starting);
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: ValueListenableBuilder<String>(
                  valueListenable: progress,
                  builder: (_, v, _) => Text(v),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    try {
      final result = await ref
          .read(customerMaintenanceProvider)
          .backfillSearchFields(
            onProgress: (scanned, patched) =>
                progress.value = context.l10n.scannedUpdated(scanned, patched),
          );
      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        context.showSnack(
          context.l10n.doneScannedUpdated(result.scanned, result.patched),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        context.showError(e);
      }
    } finally {
      progress.dispose();
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: AppSpacing.xs,
              bottom: AppSpacing.sm,
            ),
            child: Text(
              title.toUpperCase(),
              style: context.text.labelSmall?.copyWith(
                color: context.palette.textMuted,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
