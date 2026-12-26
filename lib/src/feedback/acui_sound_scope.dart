import 'dart:async';

import 'package:flutter/widgets.dart';

import 'acui_sound.dart';
import 'acui_sound_player.dart';

/// Configuration for ACUI's optional sound feedback layer.
///
/// Pass it to `ACUIApp(sounds: ...)` or build an [ACUISoundScope] directly.
/// When no scope is present in the tree every sound event is a safe no-op.
class ACUISoundConfig {
  const ACUISoundConfig({
    this.player = const ACUISilentSoundPlayer(),
    this.enabled = true,
    this.playOnHover = false,
    this.throttle = const Duration(milliseconds: 60),
  });

  /// Backend that turns semantic [ACUISound] events into audio.
  final ACUISoundPlayer player;

  /// Global switch. When false no sound is dispatched.
  final bool enabled;

  /// Whether hovering interactive surfaces emits [ACUISound.hover].
  /// Disabled by default to keep desktop interfaces calm.
  final bool playOnHover;

  /// Minimum interval between two consecutive triggers of the same sound.
  /// Prevents machine-gun repeats on rapid taps or list scrubbing.
  final Duration throttle;

  /// Returns a copy with the provided fields overridden.
  ACUISoundConfig copyWith({
    ACUISoundPlayer? player,
    bool? enabled,
    bool? playOnHover,
    Duration? throttle,
  }) {
    return ACUISoundConfig(
      player: player ?? this.player,
      enabled: enabled ?? this.enabled,
      playOnHover: playOnHover ?? this.playOnHover,
      throttle: throttle ?? this.throttle,
    );
  }
}

/// Provides sound feedback configuration to ACUI components.
///
/// ```dart
/// ACUIApp(
///   sounds: ACUISoundConfig(player: myPlayer),
///   home: const MyHome(),
/// )
/// ```
///
/// Without a scope, components stay silent. Nest another scope with
/// `enabled: false` to silence a subtree.
class ACUISoundScope extends StatefulWidget {
  const ACUISoundScope({
    required this.child,
    this.player = const ACUISilentSoundPlayer(),
    this.enabled = true,
    this.playOnHover = false,
    this.throttle = const Duration(milliseconds: 60),
    super.key,
  });

  final Widget child;
  final ACUISoundPlayer player;
  final bool enabled;
  final bool playOnHover;
  final Duration throttle;

  @override
  State<ACUISoundScope> createState() => _ACUISoundScopeState();
}

class _ACUISoundScopeState extends State<ACUISoundScope> {
  final Stopwatch _clock = Stopwatch()..start();
  final Map<ACUISound, int> _lastPlayedMicros = {};

  void _play(ACUISound sound) {
    if (!widget.enabled) return;
    if (sound == ACUISound.hover && !widget.playOnHover) return;
    final now = _clock.elapsedMicroseconds;
    final last = _lastPlayedMicros[sound];
    final throttleMicros = widget.throttle.inMicroseconds;
    if (last != null && now - last < throttleMicros) return;
    _lastPlayedMicros[sound] = now;
    unawaited(_dispatch(sound));
  }

  Future<void> _dispatch(ACUISound sound) async {
    try {
      await widget.player.play(sound);
    } on Object catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'animal_crossing_ui',
          context: ErrorDescription('while playing the ACUI sound "$sound"'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _ACUISoundBinding(onPlay: _play, child: widget.child);
  }
}

class _ACUISoundBinding extends InheritedWidget {
  const _ACUISoundBinding({required this.onPlay, required super.child});

  final ValueChanged<ACUISound> onPlay;

  @override
  bool updateShouldNotify(_ACUISoundBinding oldWidget) =>
      oldWidget.onPlay != onPlay;
}

/// Static helpers used by ACUI widgets to emit semantic sound events.
abstract final class ACUISounds {
  /// Emits [sound] to the nearest [ACUISoundScope], if any.
  ///
  /// Safe to call from event handlers even when no scope exists.
  static void play(BuildContext context, ACUISound sound) {
    context.getInheritedWidgetOfExactType<_ACUISoundBinding>()?.onPlay(sound);
  }

  /// Emits [ACUISound.hover] to the nearest [ACUISoundScope].
  ///
  /// The scope ignores it unless `playOnHover` is enabled.
  static void hover(BuildContext context) => play(context, ACUISound.hover);
}
