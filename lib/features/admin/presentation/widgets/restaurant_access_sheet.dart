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
      title: 'Access & limits',
      subtitle:
          '${widget.business.name} · these limits apply to the restaurant '
          'owner and staff. Super admins are never limited.',
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save_rounded),
          label: const Text('Save'),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SectionLabel('Floor plan'),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: const Text('Allow floor plan editing'),
            subtitle: const Text(
              'Turn off to make the layout read-only for this restaurant.',
            ),
            value: _canEditLayout,
            onChanged: (v) => setState(() => _canEditLayout = v),
          ),
          _LimitField(
            controller: _maxFloors,
            label: 'Maximum floors',
            hint: 'e.g. 2',
            helper: 'Includes adding and accessing floors.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const _SectionLabel('Menu'),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: const Text('Allow menu editing'),
            subtitle: const Text(
              'Turn off to make categories and items read-only.',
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
                  label: 'Max categories',
                  hint: 'e.g. 10',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _LimitField(
                  controller: _maxItems,
                  label: 'Max items',
                  hint: 'e.g. 120',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const _SectionLabel('Customers'),
          _LimitField(
            controller: _maxCustomers,
            label: 'Maximum customers',
            hint: 'e.g. 500',
            helper:
                'Blocks manually adding customers once the limit is reached.',
          ),
          gap,
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: const Text('Show “Rebuild customer search index”'),
            subtitle: const Text(
              'If off, only a super admin can rebuild the search index. '
              'Diagnostics & logs are always super-admin only.',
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
          helperText: helper ?? 'Leave empty for unlimited',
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
