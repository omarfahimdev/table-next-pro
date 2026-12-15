import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../extensions/context_extensions.dart';
import '../phone/phone_editing_controller.dart';
import '../phone/phone_region.dart';
import '../theme/app_tokens.dart';
import '../utils/phone_utils.dart';
import 'country_picker_sheet.dart';

/// Keystroke filters for a phone field: local-script digits become ASCII and
/// only characters a phone number can contain are kept.
final List<TextInputFormatter> phoneInputFormatters = <TextInputFormatter>[
  const _AsciiDigitsFormatter(),
  FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-\s().]')),
];

class _AsciiDigitsFormatter extends TextInputFormatter {
  const _AsciiDigitsFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final ascii = PhoneUtils.asciiDigits(newValue.text);
    return ascii == newValue.text ? newValue : newValue.copyWith(text: ascii);
  }
}

/// Validation message for a phone field, or null when it is acceptable.
///
/// A blank value is an error only when [required]; a filled value must be a
/// valid number of the selected country or an international `+` number.
String? validatePhone(
  BuildContext context,
  PhoneEditingController controller, {
  bool required = true,
}) {
  if (controller.isBlank) {
    return required ? context.l10n.enterAPhoneNumber : null;
  }
  if (controller.isValid) return null;
  final country = PhoneRegions.of(
    controller.effectiveRegion,
  ).nameFor(Localizations.localeOf(context));
  return context.l10n.invalidPhoneForCountry(country);
}

/// The flag and dial code shown at the start of a phone field. Tapping it
/// opens the country list.
class PhoneRegionButton extends StatelessWidget {
  const PhoneRegionButton({super.key, required this.controller});

  final PhoneEditingController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final region = PhoneRegions.of(controller.effectiveRegion);
        final name = region.nameFor(Localizations.localeOf(context));
        return Tooltip(
          message: context.l10n.changeCountryCode(name, region.dialLabel),
          child: InkWell(
            borderRadius: AppRadius.smAll,
            onTap: () async {
              final picked = await CountryPickerSheet.show(
                context,
                selected: region.code,
                pinned: [PhoneRegions.detectDeviceCode()],
              );
              if (picked != null) controller.selectRegion(picked);
            },
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: AppSpacing.md,
                end: AppSpacing.xs,
              ),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(region.flag, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: AppSpacing.xs),
                    Text(region.dialLabel, style: context.text.bodyMedium),
                    const Icon(Icons.arrow_drop_down_rounded, size: 20),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A phone number field with a country selector.
///
/// The country defaults to what [controller] was created with (normally the
/// restaurant's country). Numbers typed with `+` keep their own country.
/// Read the result with [PhoneEditingController.e164].
class PhoneInputField extends StatelessWidget {
  const PhoneInputField({
    super.key,
    required this.controller,
    this.label,
    this.required = true,
    this.autofocus = false,
    this.focusNode,
    this.textInputAction,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final PhoneEditingController controller;
  final String? label;
  final bool required;
  final bool autofocus;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => TextFormField(
        controller: controller,
        focusNode: focusNode,
        autofocus: autofocus,
        keyboardType: TextInputType.phone,
        textInputAction: textInputAction,
        textDirection: TextDirection.ltr,
        textAlign: rtl ? TextAlign.right : TextAlign.left,
        autofillHints: const [AutofillHints.telephoneNumberNational],
        inputFormatters: phoneInputFormatters,
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (_) => validatePhone(context, controller, required: required),
        decoration: InputDecoration(
          labelText:
              label ??
              (required ? context.l10n.phone2 : context.l10n.phoneOptional),
          hintText: PhoneRegions.of(controller.effectiveRegion).example,
          prefixIcon: PhoneRegionButton(controller: controller),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
        ),
      ),
    );
  }
}
