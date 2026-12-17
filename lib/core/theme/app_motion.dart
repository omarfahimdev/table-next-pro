import 'package:flutter/widgets.dart';

/// Motion helpers that honour the platform "reduce motion" setting.
///
/// Every animation in the app resolves its duration through [motion], so a
/// user who turned animations off gets the end state immediately and nothing
/// depends on an animation to be correct.
extension AppMotionX on BuildContext {
  /// Whether the user asked the OS to minimise animation.
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);

  /// [duration], or [Duration.zero] when motion is reduced.
  Duration motion(Duration duration) => reduceMotion ? Duration.zero : duration;
}
