/// Original cozy sound pack and `audioplayers`-backed player for
/// Animal Crossing UI (ACUI).
///
/// Wire it into an ACUI app with `ACUISoundConfig`:
///
/// ```dart
/// final player = ACUIAudioPlayersSoundPlayer();
/// ACUIApp(
///   sounds: ACUISoundConfig(player: player),
///   home: const MyHome(),
/// );
/// ```
library;

export 'src/acui_audio_players_sound_player.dart';
export 'src/acui_sound_pack.dart';
