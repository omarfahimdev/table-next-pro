import 'package:flutter/widgets.dart';

import '../utils/phone_utils.dart';

/// A [TextEditingController] for a phone number that also remembers which
/// country the number is typed for.
///
/// The text is whatever the user typed; [region] says how to read it when it
/// has no leading `+`. Read [e164] when saving.
class PhoneEditingController extends TextEditingController {
  PhoneEditingController({required String region, String? stored})
    : _region = region.toUpperCase() {
    if (stored != null && stored.trim().isNotEmpty) setStored(stored);
  }

  String _region;

  /// The country a number without `+` is read as.
  String get region => _region;

  set region(String value) {
    final next = value.toUpperCase();
    if (next == _region) return;
    _region = next;
    notifyListeners();
  }

  /// The country the current text belongs to: its own when typed with `+`,
  /// otherwise [region]. This is what the flag button shows.
  String get effectiveRegion =>
      PhoneUtils.regionOf(text, fallback: _region);

  /// The current number in E.164 form, or null when it is empty or invalid.
  String? get e164 => PhoneUtils.toE164(text, region: _region);

  bool get isValid => e164 != null;

  bool get isBlank => text.trim().isEmpty;

  /// Switches the field to [code] when the user picks a country.
  ///
  /// A number typed with its own `+` country code is rewritten as the bare
  /// national number, so the picked country and the text cannot disagree.
  void selectRegion(String code) {
    final next = code.toUpperCase();
    if (text.trim().startsWith('+')) {
      final national = PhoneUtils.tryParse(text)?.nsn ?? '';
      _region = next;
      value = TextEditingValue(
        text: national,
        selection: TextSelection.collapsed(offset: national.length),
      );
      notifyListeners();
      return;
    }
    region = next;
  }

  /// Fills the field from a stored number (E.164, or a legacy local number
  /// read as [region]), switching [region] to the number's own country.
  void setStored(String stored) {
    final parts = PhoneUtils.splitForEditing(stored, fallbackRegion: _region);
    _region = parts.region;
    value = TextEditingValue(
      text: parts.text,
      selection: TextSelection.collapsed(offset: parts.text.length),
    );
    notifyListeners();
  }
}
