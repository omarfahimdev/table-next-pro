import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/phone/phone_editing_controller.dart';
import '../../../../core/phone/phone_region.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/currency_catalog.dart';
import '../../../../core/utils/pin_hasher.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/country_select_field.dart';
import '../../../../core/widgets/phone_input_field.dart';
import '../../../admin/data/admin_service.dart';
import '../../../business/domain/entities/business.dart';
import '../controllers/session_controller.dart';
import '../widgets/auth_layout.dart';

/// Provisioning wizard: creates a business and its owner account.
///
/// * As a super admin ([adminMode] = true) it returns to the platform
///   dashboard and stays signed in.
/// * Direct provisioning (legacy) links this device to the new business.
class BusinessSetupScreen extends ConsumerStatefulWidget {
  const BusinessSetupScreen({super.key, this.adminMode = false});

  final bool adminMode;

  @override
  ConsumerState<BusinessSetupScreen> createState() =>
      _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends ConsumerState<BusinessSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _name = TextEditingController();
  final _address = TextEditingController();

  /// Country of the restaurant. Starts as the country the device is set up
  /// for and drives the phone dial code and the default currency.
  late String _country = PhoneRegions.detectDeviceCode();
  late final PhoneEditingController _phone = PhoneEditingController(
    region: _country,
  );
  late final TextEditingController _currencyCode = TextEditingController(
    text: CurrencyCatalog.forRegion(_country).code,
  );
  late final TextEditingController _currencySymbol = TextEditingController(
    text: CurrencyCatalog.forRegion(_country).symbol,
  );
  bool _currencyEdited = false;
  final _tax = TextEditingController(text: '5');
  final _service = TextEditingController(text: '0');
  final _ownerName = TextEditingController();
  final _username = TextEditingController();
  final _pin = TextEditingController();
  final _pinConfirm = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [
      _code,
      _name,
      _phone,
      _address,
      _currencyCode,
      _currencySymbol,
      _tax,
      _service,
      _ownerName,
      _username,
      _pin,
      _pinConfirm,
    ]) {
      c.dispose();
    }
    super.dispose();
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

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    try {
      final business = Business(
        id: '',
        name: _name.text.trim(),
        phone: _phone.e164 ?? _phone.text.trim(),
        countryCode: _country,
        address: _address.text.trim(),
        currencyCode: _currencyCode.text.trim().toUpperCase(),
        currencySymbol: _currencySymbol.text.trim(),
        taxRate: double.tryParse(_tax.text) ?? 0,
        serviceChargeRate: double.tryParse(_service.text) ?? 0,
      );
      if (widget.adminMode) {
        await ref
            .read(adminServiceProvider)
            .createRestaurant(
              business: business,
              ownerName: _ownerName.text,
              username: _username.text,
              pin: _pin.text,
            );
        if (!mounted) return;
        context.pop();
        context.showSnack(
          context.l10n.createdTheOwnerCanActivateTheir(business.name),
        );
        return;
      }
      await ref
          .read(sessionControllerProvider.notifier)
          .provisionBusiness(
            provisioningCode: _code.text,
            business: business,
            ownerName: _ownerName.text,
            username: _username.text,
            pin: _pin.text,
          );
    } catch (e) {
      if (mounted) context.showSnack(errorMessageOf(e), error: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? context.l10n.requiredLabel : null;

  String? _percent(String? v) {
    final value = double.tryParse(v ?? '');
    if (value == null || value < 0 || value > 100) return '0 – 100';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.md);
    final percentFormatter = FilteringTextInputFormatter.allow(
      RegExp(r'^\d{0,3}(\.\d{0,2})?'),
    );

    return AuthLayout(
      heroTitle: widget.adminMode
          ? context.l10n.addANewRestaurant
          : context.l10n.openYourRestaurant,
      heroSubtitle: widget.adminMode
          ? context.l10n.createTheRestaurantWorkspaceAndIts
          : context.l10n.createTheBusinessWorkspaceAndThe,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    context.l10n.newRestaurant,
                    style: context.text.headlineSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            if (!widget.adminMode && AppConfig.provisioningCode.isNotEmpty) ...[
              _SectionLabel(context.l10n.authorisation),
              TextFormField(
                controller: _code,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: context.l10n.provisioningCode,
                  prefixIcon: const Icon(Icons.key_rounded),
                ),
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
            _SectionLabel(context.l10n.restaurant),
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: context.l10n.restaurantName,
                prefixIcon: const Icon(Icons.storefront_rounded),
              ),
              validator: _required,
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
              label: context.l10n.phoneOptional,
              required: false,
              textInputAction: TextInputAction.next,
            ),
            gap,
            TextFormField(
              controller: _address,
              maxLines: 2,
              minLines: 1,
              decoration: InputDecoration(
                labelText: context.l10n.address,
                prefixIcon: const Icon(Icons.place_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _SectionLabel(context.l10n.billing),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _currencyCode,
                    textCapitalization: TextCapitalization.characters,
                    onChanged: (_) => _currencyEdited = true,
                    decoration: InputDecoration(
                      labelText: context.l10n.currencyCode,
                    ),
                    validator: _required,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: TextFormField(
                    controller: _currencySymbol,
                    onChanged: (_) => _currencyEdited = true,
                    decoration: InputDecoration(labelText: context.l10n.symbol),
                    validator: _required,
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
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [percentFormatter],
                    decoration: InputDecoration(labelText: context.l10n.vatTax),
                    validator: _percent,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: TextFormField(
                    controller: _service,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [percentFormatter],
                    decoration: InputDecoration(
                      labelText: context.l10n.serviceCharge,
                    ),
                    validator: _percent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            _SectionLabel(context.l10n.ownerAccount),
            TextFormField(
              controller: _ownerName,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: context.l10n.fullName,
                prefixIcon: const Icon(Icons.badge_outlined),
              ),
              validator: _required,
            ),
            gap,
            TextFormField(
              controller: _username,
              autocorrect: false,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._-]')),
              ],
              decoration: InputDecoration(
                labelText: context.l10n.username,
                helperText: context.l10n.usedOncePerDeviceToActivate,
                prefixIcon: const Icon(Icons.alternate_email_rounded),
              ),
              validator: (v) => (v == null || v.trim().length < 3)
                  ? context.l10n.atLeast3Characters
                  : null,
            ),
            gap,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _pin,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: AppConfig.pinLength,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: context.l10n.pin,
                      counterText: '',
                    ),
                    validator: (v) => PinHasher.validate(v ?? ''),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: TextFormField(
                    controller: _pinConfirm,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: AppConfig.pinLength,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: context.l10n.confirmPin,
                      counterText: '',
                    ),
                    validator: (v) =>
                        v != _pin.text ? context.l10n.pinsDoNotMatch : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            LoadingButton(
              label: context.l10n.createRestaurant,
              icon: Icons.rocket_launch_rounded,
              loading: _loading,
              expand: true,
              onPressed: _submit,
            ),
          ],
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
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Text(
        text.toUpperCase(),
        style: context.text.labelSmall?.copyWith(
          color: context.palette.textMuted,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
