import 'acui_sound.dart';

/// Plays semantic [ACUISound] events for Animal Crossing UI components.
///
/// Implementations are supplied by the application (for example a player
/// backed by `audioplayers` from the companion `animal_crossing_ui_sounds`
/// package, or an in-memory recorder in tests). The UI library itself never
/// imports an audio plugin.
///
/// The `animal_crossing_ui` sound scope catches errors thrown by [play] and
/// reports them through `FlutterError.reportError`, so implementations should
/// simply return a future that completes when playback is dispatched (or
/// immediately for fire-and-forget players).
// ignore: one_member_abstracts - a named interface keeps the public player API explicit.
abstract interface class ACUISoundPlayer {
  /// Plays [sound].
  Future<void> play(ACUISound sound);
}

/// Default no-op player used when no sound backend is configured.
class ACUISilentSoundPlayer implements ACUISoundPlayer {
  const ACUISilentSoundPlayer();

  @override
  Future<void> play(ACUISound sound) async {}
}
