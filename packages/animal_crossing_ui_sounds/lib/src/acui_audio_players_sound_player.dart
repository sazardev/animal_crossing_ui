import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:audioplayers/audioplayers.dart';

import 'acui_sound_pack.dart';

/// [ACUISoundPlayer] backed by `audioplayers` with a small round-robin pool of
/// voices so short effects can overlap without cutting each other off.
///
/// Call [preload] once (for example from `initState`) to warm the asset cache;
/// [play] also warms it on demand. Always call [dispose] when the app owning
/// the player is torn down.
class ACUIAudioPlayersSoundPlayer implements ACUISoundPlayer {
  ACUIAudioPlayersSoundPlayer({
    this.pack = const ACUISoundPack.island(),
    this.volume = 0.7,
    int voices = 3,
    AudioCache? audioCache,
  }) : assert(voices > 0, 'voices must be greater than zero'),
       _audioCache = audioCache ?? AudioCache(prefix: pack.assetPrefix),
       _voices = List.generate(voices, (_) => AudioPlayer(), growable: false);

  /// Sound mapping used to resolve [ACUISound] events to audio assets.
  final ACUISoundPack pack;

  /// Playback volume from 0.0 to 1.0.
  final double volume;

  final AudioCache _audioCache;
  final List<AudioPlayer> _voices;
  Future<void>? _warmup;
  int _nextVoice = 0;
  bool _disposed = false;

  /// Best-effort warmup that configures the voice pool and loads every asset
  /// in [pack] into the audio cache. Repeated calls share the same future.
  Future<void> preload() => _warmup ??= _warmupInternal();

  Future<void> _warmupInternal() async {
    for (final player in _voices) {
      player.audioCache = _audioCache;
      try {
        await player.setReleaseMode(ReleaseMode.stop);
      } on Object {
        // Some platforms do not support changing release mode; playback still
        // works with the default mode.
      }
    }
    try {
      await Future.wait(pack.files.values.toSet().map(_audioCache.load));
    } on Object {
      // Warmup is best effort: play() retries loading and reports real errors.
    }
  }

  @override
  Future<void> play(ACUISound sound) async {
    if (_disposed) return;
    final file = pack.fileNameFor(sound);
    if (file == null) return;
    await preload();
    if (_disposed) return;

    final player = _voices[_nextVoice];
    _nextVoice = (_nextVoice + 1) % _voices.length;
    await player.play(AssetSource(file), volume: volume);
  }

  /// Disposes every pooled [AudioPlayer]. Safe to call more than once.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await Future.wait(_voices.map((player) => player.dispose()));
  }
}
