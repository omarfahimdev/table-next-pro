import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config/app_config.dart';
import '../core/l10n/app_l10n.dart';
import '../core/l10n/locale_controller.dart';
import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import 'inactivity_guard.dart';

class TableNextApp extends ConsumerWidget {
  const TableNextApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeControllerProvider);
    final locale = ref.watch(localeControllerProvider);

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocales.supported,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      localeResolutionCallback: (device, supported) =>
          AppLocales.resolve(device),
      routerConfig: router,
      builder: (context, child) {
        // Keep the context-free accessor (`appL10n`) and intl defaults in
        // step with the language the framework resolved.
        AppLocale.update(Localizations.localeOf(context));
        // Clamp text scaling so dense POS layouts stay usable.
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(textScaler: media.textScaler.clamp(minScaleFactor: 0.9, maxScaleFactor: 1.3)),
          child: InactivityGuard(child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}
