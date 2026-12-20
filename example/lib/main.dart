import 'dart:async';

import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:animal_crossing_ui_sounds/animal_crossing_ui_sounds.dart';
import 'package:flutter/widgets.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const ExampleApp());
}

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  String _currentTheme =
      'island'; // Default to the official Animal Island theme
  bool _soundEnabled = true;
  final ACUIAudioPlayersSoundPlayer _soundPlayer = ACUIAudioPlayersSoundPlayer(
    volume: 0.65,
  );

  @override
  void initState() {
    super.initState();
    unawaited(_soundPlayer.preload());
  }

  @override
  void dispose() {
    unawaited(_soundPlayer.dispose());
    super.dispose();
  }

  void _changeTheme(String themeName) {
    setState(() {
      _currentTheme = themeName;
    });
  }

  void _toggleSound() {
    setState(() {
      _soundEnabled = !_soundEnabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lightTheme = ACUIThemePresets.getTheme(_currentTheme, dark: false);
    final darkTheme = ACUIThemePresets.getTheme(_currentTheme, dark: true);

    return ACUIApp(
      title: 'Animal Crossing UI Example',
      theme: lightTheme,
      darkTheme: darkTheme,
      sounds: ACUISoundConfig(
        player: _soundPlayer,
        enabled: _soundEnabled,
      ),
      home: Builder(
        builder: (context) {
          // Initialize toast controller with context
          ACUIToastController.instance.init(context);
          return HomePage(
            currentTheme: _currentTheme,
            onThemeChanged: _changeTheme,
            soundEnabled: _soundEnabled,
            onSoundToggle: _toggleSound,
          );
        },
      ),
    );
  }
}
