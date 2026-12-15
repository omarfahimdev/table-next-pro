import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/phone/phone_editing_controller.dart';
import '../../../../core/phone/phone_region.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/utils/currency_catalog.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/country_select_field.dart';
import '../../../../core/widgets/phone_input_field.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/domain/entities/user_role.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../data/repositories/business_repository_impl.dart';
import '../../domain/entities/business.dart';

/// Edit the restaurant profile and billing configuration.
class BusinessProfileScreen extends ConsumerStatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  ConsumerState<BusinessProfileScreen> createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends ConsumerState<BusinessProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  Business? _initial;
  final _name = TextEditingController();
  final _phone = PhoneEditingController(region: PhoneRegions.fallbackCode);
  String _country = PhoneRegions.fallbackCode;
  bool _currencyEdited = false;
  final _email = TextEditingController();
  final _address = TextEditingController();
  final _currencyCode = TextEditingController();
  final _currencySymbol = TextEditingController();
  final _tax = TextEditingController();
  final _service = TextEditingController();
  final _footer = TextEditingController();
  int _duration = 90;
  RangeValues _hours = const RangeValues(10, 23);
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final business = ref.read(currentBusinessProvider);
    if (business != null) _fill(business);
  }

  void _fill(Business b) {
    _initial = b;
    _name.text = b.name;
    _country = PhoneRegions.forBusiness(
      countryCode: b.countryCode,
      currencyCode: b.currencyCode,
    );
    _phone.region = _country;
    if (b.phone.trim().isNotEmpty) _phone.setStored(b.phone);
    _email.text = b.email;
    _address.text = b.address;
    _currencyCode.text = b.currencyCode;
    _currencySymbol.text = b.currencySymbol;
    _tax.text = _trim(b.taxRate);
    _service.text = _trim(b.serviceChargeRate);
    _footer.text = b.billFooter;
    _duration = b.defaultReservationMinutes;
    _hours = RangeValues(b.openingHour.toDouble(), b.closingHour.toDouble());
  }

  void _onCountryChanged(String code) {
    setState(() {
      _country = code;
      _phone.region = code;
      if (!_currencyEdited) {
        final currency = CurrencyCatalog.forRegion(code);
        _currencyCode.text = currency.code;
        _currencySymbol.text = currency.symbol;
      }
    });
  }

  String _trim(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  @override
  void dispose() {
    for (final c in [
      _name,
      _phone,
      _email,
      _address,
      _currencyCode,
      _currencySymbol,
      _tax,
      _service,
      _footer,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final initial = _initial;
    if (initial == null || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    final updated = initial.copyWith(
      name: _name.text.trim(),
      phone: _phone.e164 ?? _phone.text.trim(),
      countryCode: _country,
      email: _email.text.trim(),
      address: _address.text.trim(),
      currencyCode: _currencyCode.text.trim().toUpperCase(),
      currencySymbol: _currencySymbol.text.trim(),
      taxRate: double.tryParse(_tax.text) ?? 0,
      serviceChargeRate: double.tryParse(_service.text) ?? 0,
      billFooter: _footer.text.trim(),
      defaultReservationMinutes: _duration,
      openingHour: _hours.start.round(),
      closingHour: _hours.end.round(),
    );
    try {
      await ref.read(businessRepositoryProvider).updateBusiness(updated);
      ref.read(sessionControllerProvider.notifier).replaceBusiness(updated);
      if (mounted) context.showSnack(context.l10n.restaurantProfileSaved);
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String? _percent(String? v) {
    final value = double.tryParse(v ?? '');
    if (value == null || value < 0 || value > 100) return '0 – 100';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(hasPermissionProvider(Permission.manageBusiness));
    if (_initial == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!canEdit) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.restaurantProfile)),
        body: EmptyState(
          icon: Icons.lock_outline_rounded,
          title: context.l10n.restricted,
          message: context.l10n.onlyOwnersAndManagersCanEdit,
        ),
      );
    }

    const gap = SizedBox(height: AppSpacing.md);
    final decimal = [FilteringTextInputFormatter.allow(RegExp(r'^\d{0,3}(\.\d{0,2})?'))];

    final profile = SectionCard(
      title: context.l10n.restaurant,
      subtitle: context.l10n.shownOnReceiptsAndTheLock,
      icon: Icons.storefront_rounded,
      child: Column(
        children: [
          TextFormField(
            controller: _name,
            decoration: InputDecoration(labelText: context.l10n.name),
            validator: (v) => (v == null || v.trim().isEmpty) ? context.l10n.requiredLabel : null,
          ),
          gap,
          CountrySelectField(
            value: _country,
            onChanged: _onCountryChanged,
            helperText: context.l10n.countryHelper,
          ),
          gap,
          PhoneInputField(
            controller: _phone,
            label: context.l10n.phone,
            required: false,
          ),
          gap,
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(labelText: context.l10n.email),
          ),
          gap,
          TextFormField(
            controller: _address,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(labelText: context.l10n.address),
          ),
        ],
      ),
    );

    final billing = SectionCard(
      title: context.l10n.billing,
      subtitle: context.l10n.currencyVatAndServiceCharge,
      icon: Icons.payments_rounded,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _currencyCode,
                  onChanged: (_) => _currencyEdited = true,
                  decoration: InputDecoration(labelText: context.l10n.currencyCode),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: TextFormField(
                  controller: _currencySymbol,
                  onChanged: (_) => _currencyEdited = true,
                  decoration: InputDecoration(labelText: context.l10n.symbol),
                ),
              ),
            ],
          ),
          gap,
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _tax,
                  inputFormatters: decimal,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: context.l10n.vatTax),
                  validator: _percent,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: TextFormField(
                  controller: _service,
                  inputFormatters: decimal,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: context.l10n.serviceCharge),
                  validator: _percent,
                ),
              ),
            ],
          ),
          gap,
          TextFormField(
            controller: _footer,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(labelText: context.l10n.receiptFooter),
          ),
        ],
      ),
    );

    final reservations = SectionCard(
      title: context.l10n.reservations,
      subtitle: context.l10n.defaultsForNewBookings,
      icon: Icons.event_available_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.defaultDuration, style: context.text.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final m in const [60, 90, 120, 150, 180])
                ChoiceChip(
                  label: Text('${m ~/ 60}h${m % 60 == 0 ? '' : ' ${m % 60}m'}'),
                  selected: _duration == m,
                  onSelected: (_) => setState(() => _duration = m),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.l10n.openingHours0000(_hours.start.round(), _hours.end.round()),
            style: context.text.titleSmall,
          ),
          RangeSlider(
            values: _hours,
            min: 0,
            max: 24,
            divisions: 24,
            labels: RangeLabels('${_hours.start.round()}:00', '${_hours.end.round()}:00'),
            onChanged: (v) {
              if (v.end - v.start >= 1) setState(() => _hours = v);
            },
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.restaurantProfile),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
            child: LoadingButton(
              label: context.l10n.save,
              icon: Icons.check_rounded,
              loading: _saving,
              onPressed: _save,
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: context.pagePadding,
          child: MaxWidthBox(
            maxWidth: 1100,
            child: context.isCompact
                ? Column(
                    children: [
                      profile,
                      gap,
                      billing,
                      gap,
                      reservations,
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: profile),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Column(children: [billing, gap, reservations]),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
