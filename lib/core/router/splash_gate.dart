import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';

/// Completes once [AppConfig.splashMinDuration] has elapsed since the router
/// first reads it (i.e. app launch). The router keeps the splash screen on
/// display until both this gate and the session restore have finished, so the
/// splash is never reduced to a one-frame flash on fast launches.
final splashGateProvider = FutureProvider<void>(
  (ref) => Future<void>.delayed(AppConfig.splashMinDuration),
);
