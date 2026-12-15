import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/storage_keys.dart';
import '../services/local_storage_service.dart';
import 'app_l10n.dart';

/// The language the user picked in Settings, persisted on the device.
///
/// `null` means "follow the device language", which is the default: a phone
/// set to German opens the app in German, and any unsupported language falls
/// back to English (see [AppLocales.resolve]).
final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() {
    final stored = ref
        .watch(localStorageServiceProvider)
        .getSetting<String>(StorageKeys.localeCode);
    if (stored == null) return null;
    for (final locale in AppLocales.supported) {
      if (locale.languageCode == stored) return locale;
    }
    return null;
  }

  /// Sets the app language, or follows the device language when [locale] is
  /// null.
  Future<void> setLocale(Locale? locale) async {
    state = locale;
    // A null value deletes the stored key, i.e. back to "follow device".
    await ref
        .read(localStorageServiceProvider)
        .setSetting(StorageKeys.localeCode, locale?.languageCode);
  }
}
