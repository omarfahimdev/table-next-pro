import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../business/domain/entities/business.dart';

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
    const gap = SizedBox(height: AppSpacing.md);
    return SheetScaffold(
      title: context.l10n.accessLimits,
      subtitle:
          context.l10n.theseLimitsApplyToTheRestaurant(widget.business.name),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save_rounded),
          label: Text(context.l10n.save),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionLabel(context.l10n.floorPlan),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(context.l10n.allowFloorPlanEditing),
            subtitle: Text(
              context.l10n.turnOffToMakeTheLayout,
            ),
            value: _canEditLayout,
            onChanged: (v) => setState(() => _canEditLayout = v),
          ),
          _LimitField(
            controller: _maxFloors,
            label: context.l10n.maximumFloors,
            hint: context.l10n.eG2,
            helper: context.l10n.includesAddingAndAccessingFloors,
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionLabel(context.l10n.menu),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(context.l10n.allowMenuEditing),
            subtitle: Text(
              context.l10n.turnOffToMakeCategoriesAnd,
            ),
            value: _canManageMenu,
            onChanged: (v) => setState(() => _canManageMenu = v),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _LimitField(
                  controller: _maxCategories,
                  label: context.l10n.maxCategories,
                  hint: context.l10n.eG10,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _LimitField(
                  controller: _maxItems,
                  label: context.l10n.maxItems,
                  hint: context.l10n.eG120,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionLabel(context.l10n.customers),
          _LimitField(
            controller: _maxCustomers,
            label: context.l10n.maximumCustomers,
            hint: context.l10n.eG500,
            helper:
                context.l10n.blocksManuallyAddingCustomersOnceThe,
          ),
          gap,
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(context.l10n.showRebuildCustomerSearchIndex),
            subtitle: Text(
              context.l10n.ifOffOnlyASuperAdmin,
            ),
            value: _canRebuildIndex,
            onChanged: (v) => setState(() => _canRebuildIndex = v),
          ),
        ],
      ),
    );
  }
}

class _LimitField extends StatelessWidget {
  const _LimitField({
    required this.controller,
    required this.label,
    required this.hint,
    this.helper,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          helperText: helper ?? context.l10n.leaveEmptyForUnlimited,
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(
        text.toUpperCase(),
        style: context.text.labelSmall?.copyWith(
          color: context.palette.textMuted,
          letterSpacing: 1.1,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
