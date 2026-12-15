import 'package:phone_numbers_parser/phone_numbers_parser.dart';

import '../phone/phone_region.dart';

/// International phone number handling, backed by libphonenumber metadata.
///
/// Numbers are stored in E.164 form (`+8801712345678`). The digits of that
/// string (`8801712345678`) are the `phoneNormalized` key used for
/// de-duplication and prefix search.
///
/// Regions are ISO 3166-1 alpha-2 codes (`BD`). A region is only used to read
/// numbers typed without a country code; a number that starts with `+` always
/// carries its own country.
///
/// Customers saved before multi-country support hold Bangladeshi local
/// numbers (`01712345678`) and the key `01712345678`. [lookupKeys] and
/// [searchKeys] still match those until the one-off "rebuild search index"
/// maintenance job rewrites them.
abstract final class PhoneUtils {
  /// Country of numbers saved before multi-country support existed.
  static const String legacyRegion = 'BD';

  static final RegExp _nonDigits = RegExp(r'\D');
  static final RegExp _phoneShape = RegExp(r'^\+?[\d\s().-]+$');

  /// Maps Bengali, Arabic-Indic and Persian digits to ASCII so numbers typed
  /// on a local keyboard validate and compare equal to Latin ones.
  static String asciiDigits(String input) {
    final out = StringBuffer();
    for (final r in input.runes) {
      if (r >= 0x09E6 && r <= 0x09EF) {
        out.writeCharCode(0x30 + r - 0x09E6);
      } else if (r >= 0x0660 && r <= 0x0669) {
        out.writeCharCode(0x30 + r - 0x0660);
      } else if (r >= 0x06F0 && r <= 0x06F9) {
        out.writeCharCode(0x30 + r - 0x06F0);
      } else {
        out.writeCharCode(r);
      }
    }
    return out.toString();
  }

  static IsoCode? _iso(String? region) =>
      region == null ? null : isoCodeConversionMap[region.toUpperCase()];

  /// Parses [input], reading it as a number of [region] unless it starts
  /// with `+`. Returns null when it cannot be parsed at all.
  static PhoneNumber? tryParse(String input, {String? region}) {
    final cleaned = asciiDigits(input).trim();
    if (cleaned.isEmpty) return null;
    try {
      return PhoneNumber.parse(
        cleaned,
        callerCountry: cleaned.startsWith('+') ? null : _iso(region),
      );
    } on Exception {
      return null;
    }
  }

  /// [input] as an E.164 string, or null when it is not a valid number.
  static String? toE164(String input, {String? region}) {
    final parsed = tryParse(input, region: region);
    if (parsed == null || !parsed.isValid()) return null;
    return parsed.international;
  }

  /// Whether [input] is a valid number of [region] or a valid international
  /// number.
  static bool isValid(String input, {String? region}) =>
      toE164(input, region: region) != null;

  /// Digits-only key for de-duplication: the E.164 digits when [input] is a
  /// valid number, otherwise every digit found in it.
  static String normalize(String input, {String? region}) {
    final e164 = toE164(input, region: region);
    if (e164 != null) return e164.substring(1);
    return asciiDigits(input).replaceAll(_nonDigits, '');
  }

  /// Every `phoneNormalized` value an existing customer with this number can
  /// have: the E.164 digits, plus the legacy local key for Bangladeshi
  /// numbers.
  static List<String> lookupKeys(String input, {String? region}) {
    final parsed = tryParse(input, region: region);
    if (parsed == null || !parsed.isValid()) {
      final digits = normalize(input);
      return digits.isEmpty ? const [] : [digits];
    }
    return [
      '${parsed.countryCode}${parsed.nsn}',
      if (parsed.isoCode == IsoCode.BD) '0${parsed.nsn}',
    ];
  }

  /// Prefix keys for searching while a number is still being typed. A number
  /// without `+` is read as a [region] number: its leading trunk `0` is
  /// dropped and the dial code put in front. Bangladeshi searches also get
  /// the legacy local-form key.
  static List<String> searchKeys(String input, {required String region}) {
    final text = asciiDigits(input).trim();
    final digits = text.replaceAll(_nonDigits, '');
    if (digits.isEmpty) return const [];
    final String key;
    if (text.startsWith('+')) {
      key = digits;
    } else if (text.startsWith('00')) {
      key = digits.substring(2);
    } else {
      final dial = PhoneRegions.byCode(region)?.dialCode ?? '';
      key = dial + (digits.startsWith('0') ? digits.substring(1) : digits);
    }
    if (key.isEmpty) return const [];
    return [
      key,
      if (key.startsWith('880')) '0${key.substring(3)}',
    ];
  }

  /// Whether [input] looks like a phone number rather than a name.
  static bool looksLikePhone(String input) {
    final trimmed = asciiDigits(input).trim();
    return trimmed.isNotEmpty && _phoneShape.hasMatch(trimmed);
  }

  /// The country a typed number belongs to: its own country when it starts
  /// with `+` and parses, otherwise [fallback].
  static String regionOf(String input, {required String fallback}) {
    final text = asciiDigits(input).trim();
    if (!text.startsWith('+')) return fallback;
    return tryParse(text)?.isoCode.name ?? fallback;
  }

  /// A stored number as the pieces an input field needs: the country and the
  /// number without its trunk prefix (`1712-345678`), which reads correctly
  /// next to the dial code the field shows.
  static ({String region, String text}) splitForEditing(
    String stored, {
    required String fallbackRegion,
  }) {
    final parsed = tryParse(stored, region: fallbackRegion);
    if (parsed == null) return (region: fallbackRegion, text: stored);
    return (
      region: parsed.isoCode.name,
      text: parsed.format(format: PhoneNumberFormat.nsn),
    );
  }

  /// A number for display. Valid numbers are formatted per their country,
  /// internationally (`+880 1712-345678`) unless [homeRegion] is the
  /// number's own country, where the national form is shown. Legacy local
  /// Bangladeshi numbers keep their `01712-345678` grouping.
  static String display(String input, {String? region, String? homeRegion}) {
    final parsed = tryParse(input, region: region);
    if (parsed != null && parsed.isValid()) {
      final local =
          homeRegion != null && parsed.isoCode.name == homeRegion.toUpperCase();
      return parsed.format(
        format: local
            ? PhoneNumberFormat.national
            : PhoneNumberFormat.international,
      );
    }
    final digits = asciiDigits(input).replaceAll(_nonDigits, '');
    if (digits.length == 11 && digits.startsWith('01')) {
      return '${digits.substring(0, 5)}-${digits.substring(5)}';
    }
    return input;
  }
}
