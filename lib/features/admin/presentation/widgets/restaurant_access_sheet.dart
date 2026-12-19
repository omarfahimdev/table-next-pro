import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../business/domain/entities/business.dart';
import 'settings_group.dart';

/// Lets the platform super admin configure what a restaurant may do.
///
/// Returns the updated [Business] (not yet saved) or null when cancelled.
Future<Business?> showRestaurantAccessSheet(
  BuildContext context, {
  required Business business,
}) => showAdaptiveSheet<Business>(
  context: context,
  maxWidth: 640,
  builder: (_) => _RestaurantAccessSheet(business: business),
);

class _RestaurantAccessSheet extends StatefulWidget {
  const _RestaurantAccessSheet({required this.business});

  final Business business;

  @override
  State<_RestaurantAccessSheet> createState() => _RestaurantAccessSheetState();
}

class _RestaurantAccessSheetState extends State<_RestaurantAccessSheet> {
  late bool _canEditLayout = widget.business.ownerCanEditLayout;
  late bool _canManageMenu = widget.business.ownerCanManageMenu;
  late bool _canRebuildIndex = widget.business.ownerCanRebuildCustomerIndex;
  late final _maxFloors = _numberController(widget.business.maxFloors);
  late final _maxCategories = _numberController(
    widget.business.maxMenuCategories,
  );
  late final _maxItems = _numberController(widget.business.maxMenuItems);
  late final _maxCustomers = _numberController(widget.business.maxCustomers);

  static TextEditingController _numberController(int value) =>
      TextEditingController(text: value > 0 ? '$value' : '');

  @override
  void dispose() {
    for (final c in [_maxFloors, _maxCategories, _maxItems, _maxCustomers]) {
      c.dispose();
    }
    super.dispose();
  }

  int _valueOf(TextEditingController controller) =>
      int.tryParse(controller.text.trim()) ?? 0;

  void _save() {
    Navigator.of(context).pop(
      widget.business.copyWith(
        ownerCanEditLayout: _canEditLayout,
        maxFloors: _valueOf(_maxFloors),
        ownerCanManageMenu: _canManageMenu,
        maxMenuCategories: _valueOf(_maxCategories),
        maxMenuItems: _valueOf(_maxItems),
        maxCustomers: _valueOf(_maxCustomers),
        ownerCanRebuildCustomerIndex: _canRebuildIndex,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: AppSpacing.xl);

    return SheetScaffold(
      title: l10n.accessLimits,
      subtitle: l10n.theseLimitsApplyToTheRestaurant(widget.business.name),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save_rounded),
          label: Text(l10n.save),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsGroup(
            title: l10n.floorPlan,
            children: [
              SettingsSwitchTile(
                title: l10n.allowFloorPlanEditing,
                subtitle: l10n.turnOffToMakeTheLayout,
                value: _canEditLayout,
                onChanged: (v) => setState(() => _canEditLayout = v),
              ),
              _LimitRow(
                controller: _maxFloors,
                label: l10n.maximumFloors,
                helper: l10n.includesAddingAndAccessingFloors,
              ),
            ],
          ),
          gap,
          SettingsGroup(
            title: l10n.menu,
            children: [
              SettingsSwitchTile(
                title: l10n.allowMenuEditing,
                subtitle: l10n.turnOffToMakeCategoriesAnd,
                value: _canManageMenu,
                onChanged: (v) => setState(() => _canManageMenu = v),
              ),
              _LimitRow(controller: _maxCategories, label: l10n.maxCategories),
              _LimitRow(controller: _maxItems, label: l10n.maxItems),
            ],
          ),
          gap,
          SettingsGroup(
            title: l10n.customers,
            children: [
              _LimitRow(
                controller: _maxCustomers,
                label: l10n.maximumCustomers,
                helper: l10n.blocksManuallyAddingCustomersOnceThe,
              ),
              SettingsSwitchTile(
                title: l10n.showRebuildCustomerSearchIndex,
                subtitle: l10n.ifOffOnlyASuperAdmin,
                value: _canRebuildIndex,
                onChanged: (v) => setState(() => _canRebuildIndex = v),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A numeric limit: label (and optional hint) on the left, a compact field on
/// the right. Empty means unlimited, which the field's placeholder says.
class _LimitRow extends StatelessWidget {
  const _LimitRow({
    required this.controller,
    required this.label,
    this.helper,
  });

  final TextEditingController controller;
  final String label;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.text.titleSmall),
                if (helper != null)
                  Text(
                    helper!,
                    style: context.text.bodySmall?.copyWith(
                      color: context.palette.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          SizedBox(
            width: 120,
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.end,
              maxLength: 7,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                isDense: true,
                counterText: '',
                hintText: context.l10n.unlimited,
                semanticCounterText: label,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
