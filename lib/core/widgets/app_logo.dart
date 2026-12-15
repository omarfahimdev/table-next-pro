import 'package:flutter/material.dart';

import '../config/app_config.dart';
import '../constants/asset_paths.dart';

/// The TableNext Pro logo at a square [size].
///
/// The artwork is a red disc with the cutlery knocked out to transparency,
/// so it adapts to whatever surface it sits on. On a coloured or gradient
/// background, wrap it in a light tile (see the auth hero panel) so the
/// red disc keeps its contrast.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 40});

  /// Width and height in logical pixels.
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AssetPaths.logo,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      semanticLabel: AppConfig.appName,
    );
  }
}
