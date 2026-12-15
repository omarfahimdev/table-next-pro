/// Paths of bundled asset files.
///
/// Keep every `assets/...` literal here so a rename touches one place and
/// `pubspec.yaml` stays the only other file that knows the folder layout.
abstract final class AssetPaths {
  /// Brand logo: 512×512 transparent PNG, downscaled from
  /// `assets/luncher/luncher.png` (the full-size source that
  /// `flutter_launcher_icons` reads and that is deliberately not bundled).
  static const String logo = 'assets/branding/logo.png';
}
