import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../extensions/context_extensions.dart';
import '../l10n/app_l10n.dart';
import '../l10n/locale_controller.dart';

/// Compact language switcher for screens shown before sign-in (activation,
/// business setup, lock screen). Shares [localeControllerProvider] with the
/// Settings picker, so the choice persists and applies app-wide at once.
class LanguageMenuButton extends ConsumerWidget {
  const LanguageMenuButton({super.key});

  /// Menu value meaning "follow the device language".
  static const String _followDevice = '';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(localeControllerProvider)?.languageCode;
    final activeCode = Localizations.localeOf(context).languageCode;

    return PopupMenuButton<String>(
      tooltip: context.l10n.languageSection,
      position: PopupMenuPosition.under,
      onSelected: (code) => ref
          .read(localeControllerProvider.notifier)
          .setLocale(code == _followDevice ? null : Locale(code)),
      itemBuilder: (context) => [
        for (final locale in AppLocales.supported)
          CheckedPopupMenuItem<String>(
            value: locale.languageCode,
            checked: selected == locale.languageCode,
            child: Text(AppLocales.nativeNames[locale.languageCode]!),
          ),
        const PopupMenuDivider(),
        CheckedPopupMenuItem<String>(
          value: _followDevice,
          checked: selected == null,
          child: Text(context.l10n.languageFollowDevice),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language_rounded, size: 20),
            const SizedBox(width: 6),
            Text(
              AppLocales.nativeNames[activeCode] ?? activeCode,
              style: context.text.labelLarge,
            ),
            const Icon(Icons.arrow_drop_down_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
