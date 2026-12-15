import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';
import '../phone/phone_region.dart';
import '../theme/app_tokens.dart';
import 'dialogs.dart';

/// Searchable list of countries, shown as a bottom sheet on phones and a
/// dialog on wide screens. Pops with the chosen ISO country code.
class CountryPickerSheet extends StatefulWidget {
  const CountryPickerSheet({
    super.key,
    required this.selected,
    this.pinned = const [],
  });

  /// ISO code of the currently selected country.
  final String selected;

  /// ISO codes listed first when nothing is typed, e.g. the restaurant's and
  /// the device's country.
  final List<String> pinned;

  static Future<String?> show(
    BuildContext context, {
    required String selected,
    List<String> pinned = const [],
  }) => showAdaptiveSheet<String>(
    context: context,
    builder: (_) => CountryPickerSheet(selected: selected, pinned: pinned),
  );

  @override
  State<CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<CountryPickerSheet> {
  String _query = '';
  String? _sortedFor;
  List<PhoneRegion> _sorted = const [];

  List<PhoneRegion> _regionsFor(Locale locale) {
    if (_sortedFor != locale.languageCode) {
      _sortedFor = locale.languageCode;
      _sorted = [...PhoneRegions.all]
        ..sort((a, b) => a.nameFor(locale).compareTo(b.nameFor(locale)));
    }
    return _sorted;
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final all = _regionsFor(locale);
    final searching = _query.trim().isNotEmpty;
    final List<PhoneRegion> items;
    if (searching) {
      items = all.where((r) => r.matches(_query, locale)).toList();
    } else {
      final pinnedCodes = <String>{
        widget.selected,
        ...widget.pinned,
      }.where((c) => PhoneRegions.byCode(c) != null).toList();
      items = [
        for (final c in pinnedCodes) PhoneRegions.byCode(c)!,
        ...all.where((r) => !pinnedCodes.contains(r.code)),
      ];
    }
    final listHeight = (MediaQuery.sizeOf(context).height * 0.5).clamp(
      240.0,
      480.0,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.selectCountry, style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.md),
            TextField(
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: context.l10n.searchCountries,
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: listHeight,
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        context.l10n.noCountriesFound,
                        style: context.text.bodyMedium?.copyWith(
                          color: context.palette.textMuted,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, i) {
                        final r = items[i];
                        final selected = r.code == widget.selected;
                        return ListTile(
                          selected: selected,
                          leading: Text(
                            r.flag,
                            style: const TextStyle(fontSize: 24),
                          ),
                          title: Text(
                            r.nameFor(locale),
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(r.dialLabel),
                                if (selected) ...[
                                  const SizedBox(width: AppSpacing.sm),
                                  const Icon(Icons.check_rounded, size: 18),
                                ],
                              ],
                            ),
                          ),
                          onTap: () => Navigator.of(context).pop(r.code),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
