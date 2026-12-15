import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:country_picker/country_picker.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

import 'bn_country_names.dart';

/// A country that phone numbers and business defaults can be tied to.
///
/// Built from `country_picker`'s country list, restricted to the countries
/// `phone_numbers_parser` has numbering metadata for, so every region offered
/// to the user can actually validate numbers.
final class PhoneRegion {
  const PhoneRegion({
    required this.code,
    required this.dialCode,
    required this.englishName,
    this.example = '',
  });

  /// ISO 3166-1 alpha-2 code, upper case (`BD`).
  final String code;

  /// International dialling code without the plus sign (`880`).
  final String dialCode;

  final String englishName;

  /// A sample national number, used as the field hint.
  final String example;

  /// Dial code with the plus sign (`+880`).
  String get dialLabel => '+$dialCode';

  /// Flag emoji built from the ISO code (regional indicator symbols).
  String get flag =>
      String.fromCharCodes(code.codeUnits.map((u) => 0x1F1E6 + u - 0x41));

  /// The country name in [locale]'s language. English is the fallback for
  /// languages the name tables do not cover.
  String nameFor(Locale locale) {
    if (locale.languageCode == 'bn') {
      return bnCountryNames[code] ?? englishName;
    }
    return CountryLocalizations(locale).countryName(countryCode: code) ??
        englishName;
  }

  /// Whether this region matches a search [query] typed by the user. Matches
  /// the localized name, the English name, the ISO code and the dial code.
  bool matches(String query, Locale locale) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final digits = q.startsWith('+') ? q.substring(1) : q;
    return nameFor(locale).toLowerCase().contains(q) ||
        englishName.toLowerCase().contains(q) ||
        code.toLowerCase() == q ||
        (digits.isNotEmpty &&
            RegExp(r'^\d+$').hasMatch(digits) &&
            dialCode.startsWith(digits));
  }
}

/// The catalogue of selectable [PhoneRegion]s plus device-based detection.
abstract final class PhoneRegions {
  /// Last resort when neither the business nor the device names a country.
  static const String fallbackCode = 'US';

  static final List<PhoneRegion> all = _build();

  static final Map<String, PhoneRegion> _byCode = {
    for (final r in all) r.code: r,
  };

  static List<PhoneRegion> _build() {
    final out = <PhoneRegion>[];
    for (final c in CountryService().getAll()) {
      final iso = isoCodeConversionMap[c.countryCode];
      if (iso == null) continue;
      out.add(
        PhoneRegion(
          code: c.countryCode,
          dialCode: PhoneNumber(isoCode: iso, nsn: '').countryCode,
          englishName: c.name,
          example: c.example,
        ),
      );
    }
    out.sort((a, b) => a.englishName.compareTo(b.englishName));
    return List.unmodifiable(out);
  }

  /// The region for [code], or null when unknown.
  static PhoneRegion? byCode(String? code) =>
      code == null ? null : _byCode[code.toUpperCase()];

  /// The region for [code], falling back to [fallbackCode].
  static PhoneRegion of(String? code) =>
      byCode(code) ?? _byCode[fallbackCode]!;

  /// The country the device is set up for, read from its locale list.
  ///
  /// This is the region chosen in the device's language and region settings,
  /// not the physical location, and it needs no permission.
  static String detectDeviceCode() {
    final dispatcher = PlatformDispatcher.instance;
    for (final locale in <Locale>[dispatcher.locale, ...dispatcher.locales]) {
      final code = locale.countryCode;
      if (code != null && byCode(code) != null) return code.toUpperCase();
    }
    return fallbackCode;
  }

  /// The default country for a restaurant: its saved country, otherwise the
  /// country implied by a Bangladeshi-taka business created before countries
  /// were stored, otherwise the device's country.
  static String forBusiness({
    String countryCode = '',
    String currencyCode = '',
  }) {
    if (byCode(countryCode) != null) return countryCode.toUpperCase();
    if (currencyCode.toUpperCase() == 'BDT') return 'BD';
    return detectDeviceCode();
  }
}
