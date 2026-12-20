import 'package:animal_crossing_ui/animal_crossing_ui.dart';

/// Maps semantic [ACUISound] events to bundled audio files.
///
/// The default [ACUISoundPack.island] pack contains short, original
/// marimba/kalimba-style sounds synthesized for ACUI (no third-party or
/// Nintendo assets). Pass a custom pack with your own `assetPrefix` and
/// [files] to use app-provided sounds instead.
class ACUISoundPack {
  const ACUISoundPack({
    required this.files,
    required this.assetPrefix,
  });

  /// Cozy island pack bundled with `animal_crossing_ui_sounds`.
  const ACUISoundPack.island()
    : files = _islandFiles,
      assetPrefix = _packageAssetPrefix;

  static const String _packageAssetPrefix =
      'packages/animal_crossing_ui_sounds/assets/sounds/';

  static const Map<ACUISound, String> _islandFiles = {
    ACUISound.hover: 'hover.wav',
    ACUISound.tap: 'tap.wav',
    ACUISound.select: 'select.wav',
    ACUISound.toggle: 'toggle.wav',
    ACUISound.open: 'open.wav',
    ACUISound.close: 'close.wav',
    ACUISound.success: 'success.wav',
    ACUISound.warning: 'warning.wav',
    ACUISound.error: 'error.wav',
    ACUISound.reward: 'reward.wav',
    ACUISound.bell: 'bell.wav',
  };

  /// File name for each semantic sound. Sounds missing from the map stay
  /// silent.
  final Map<ACUISound, String> files;

  /// Directory prefix (with trailing slash) handed to `AudioCache`.
  ///
  /// For assets bundled in an application use `'assets/sounds/'`; for assets
  /// bundled in a package use `'packages/<package>/assets/sounds/'`.
  final String assetPrefix;

  /// File name mapped to [sound], or null when the pack stays silent for it.
  String? fileNameFor(ACUISound sound) => files[sound];
}
