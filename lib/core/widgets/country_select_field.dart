import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';
import '../phone/phone_region.dart';
import '../theme/app_tokens.dart';
import 'country_picker_sheet.dart';

/// A read-only field showing a country that opens [CountryPickerSheet] when
/// tapped. [value] and [onChanged] use ISO 3166-1 alpha-2 codes.
class CountrySelectField extends StatelessWidget {
  const CountrySelectField({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.helperText,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final String? label;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    final region = PhoneRegions.of(value);
    final locale = Localizations.localeOf(context);
    final text = '${region.flag}  ${region.nameFor(locale)}';

    return Semantics(
      button: true,
      label: '${label ?? context.l10n.country}, ${region.nameFor(locale)}',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: AppRadius.mdAll,
        onTap: () async {
          final picked = await CountryPickerSheet.show(
            context,
            selected: region.code,
            pinned: [PhoneRegions.detectDeviceCode()],
          );
          if (picked != null && picked != region.code) onChanged(picked);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label ?? context.l10n.country,
            helperText: helperText,
            helperMaxLines: 2,
            prefixIcon: const Icon(Icons.public_rounded),
            suffixIcon: const Icon(Icons.arrow_drop_down_rounded),
          ),
          child: Text(text, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}
