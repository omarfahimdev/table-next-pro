import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';

export '../../l10n/app_localizations.dart';

/// The languages the app ships translations for. The first entry is the
/// fallback used when the device language is not supported.
abstract final class AppLocales {
  static const Locale fallback = Locale('en');

  static const List<Locale> supported = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('ar'),
    Locale('bn'),
  ];

  /// Native names shown in the language picker (never translated, so a user
  /// can always find their own language).
  static const Map<String, String> nativeNames = <String, String>{
    'en': 'English',
    'de': 'Deutsch',
    'ar': 'العربية',
    'bn': 'বাংলা',
  };

  /// Picks the supported locale for [device], falling back to English.
  static Locale resolve(Locale? device) {
    if (device == null) return fallback;
    for (final l in supported) {
      if (l.languageCode == device.languageCode) return l;
    }
    return fallback;
  }
}

/// The locale currently shown in the UI, for code that has no [BuildContext]
/// (domain labels, repository error messages, formatters). Kept in sync by
/// the app root whenever the resolved locale changes.
abstract final class AppLocale {
  static Locale _current = AppLocales.fallback;

  static Locale get current => _current;

  static void update(Locale locale) {
    _current = AppLocales.resolve(locale);
    Intl.defaultLocale = _current.languageCode;
  }
}

/// Localized strings for the current locale, usable without a [BuildContext].
/// Prefer `context.l10n` in widgets.
AppLocalizations get appL10n => lookupAppLocalizations(AppLocale.current);
