import 'dart:async';

import 'package:flutter/services.dart';

/// The single place the app produces haptic feedback.
///
/// Call sites name an *event* (a selection, a commit) rather than an
/// intensity, and flip [enabled] once to silence everything, for example from
/// a future Settings toggle.
abstract final class AppHaptics {
  /// Master switch for every haptic in the app.
  static bool enabled = true;

  /// A row, tab or table was chosen.
  static void selection() {
    if (enabled) unawaited(HapticFeedback.selectionClick());
  }

  /// A state change was committed (seated, confirmed, ...).
  static void commit() {
    if (enabled) unawaited(HapticFeedback.lightImpact());
  }
}
