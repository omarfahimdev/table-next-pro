import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:table_next_pro/core/l10n/app_l10n.dart';
import 'package:table_next_pro/core/utils/formatters.dart';

Map<String, dynamic> _arb(String locale) =>
    jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
        as Map<String, dynamic>;

Set<String> _keys(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@')).toSet();

/// Top-level `{name}` placeholders, ignoring ICU plural/select keywords.
Set<String> _placeholders(String message) {
  final names = <String>{};
  for (final m in RegExp(r'\{(\w+)\s*[,}]').allMatches(message)) {
    names.add(m.group(1)!);
  }
  return names;
}

void main() {
  final en = _arb('en');

  group('ARB parity with the English template', () {
    for (final locale in ['de', 'ar', 'bn']) {
      test('$locale has exactly the template keys', () {
        final arb = _arb(locale);
        expect(_keys(arb).difference(_keys(en)), isEmpty, reason: 'extra keys');
        expect(_keys(en).difference(_keys(arb)), isEmpty, reason: 'missing keys');
      });

      test('$locale keeps every placeholder', () {
        final arb = _arb(locale);
        final problems = <String>[];
        for (final key in _keys(en)) {
          final expected = _placeholders(en[key] as String);
          final actual = _placeholders(arb[key] as String);
          // Arabic/other plural branches may contain literal words after
          // `=2{`, which the pattern above cannot mistake for placeholders.
          if (!actual.containsAll(expected)) {
            problems.add('$key: expected $expected, got $actual');
          }
        }
        expect(problems, isEmpty);
      });

      test('$locale uses ASCII digits only in numerals', () {
        final text = File('lib/l10n/app_$locale.arb').readAsStringSync();
        expect(RegExp('[٠-٩۰-۹০-৯]').hasMatch(text), isFalse);
      });
    }
  });

  group('locale resolution', () {
    test('device language is followed when supported', () {
      expect(AppLocales.resolve(const Locale('de', 'DE')).languageCode, 'de');
      expect(AppLocales.resolve(const Locale('ar', 'SA')).languageCode, 'ar');
      expect(AppLocales.resolve(const Locale('bn', 'BD')).languageCode, 'bn');
    });

    test('unsupported or missing device language falls back to English', () {
      expect(AppLocales.resolve(const Locale('fr', 'FR')).languageCode, 'en');
      expect(AppLocales.resolve(null).languageCode, 'en');
    });
  });

  group('formatters use ASCII digits in every language', () {
    setUpAll(initializeDateFormatting);
    tearDownAll(() => AppLocale.update(AppLocales.fallback));

    final date = DateTime(2026, 12, 16, 14, 5);
    for (final locale in AppLocales.supported) {
      test('${locale.languageCode} date, time and money', () {
        AppLocale.update(locale);
        final output = [
          Formatters.dayFull(date),
          Formatters.time(date),
          Formatters.money(1234.5),
          Formatters.number(98765),
        ].join(' ');
        expect(RegExp('[٠-٩۰-۹০-৯]').hasMatch(output), isFalse, reason: output);
        expect(Formatters.dateKey(date), '2026-12-16');
      });
    }
  });
}
