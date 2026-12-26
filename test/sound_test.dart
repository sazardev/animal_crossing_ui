import 'dart:async';

import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingSoundPlayer implements ACUISoundPlayer {
  final List<ACUISound> played = [];

  @override
  Future<void> play(ACUISound sound) async {
    played.add(sound);
  }
}

Widget _wrapSounds(
  Widget child, {
  required ACUISoundConfig sounds,
  Size size = const Size(800, 900),
}) {
  return ACUIApp(
    theme: ACUIThemeData.light(),
    darkTheme: ACUIThemeData.dark(),
    sounds: sounds,
    home: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(width: size.width, height: size.height, child: child),
    ),
  );
}

void main() {
  group('ACUI sound scope', () {
    testWidgets('ACUIApp forwards semantic sounds to the configured player', (
      tester,
    ) async {
      final player = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          Center(
            child: ACUIButton(
              onPressed: () {},
              child: const Text('Confirm'),
            ),
          ),
          sounds: ACUISoundConfig(player: player, throttle: Duration.zero),
        ),
      );
      await tester.tap(find.text('Confirm'));
      await tester.pump();
      expect(player.played, [ACUISound.tap]);
    });

    testWidgets('silent when no scope or no player is configured', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        ACUIApp(
          theme: ACUIThemeData.light(),
          darkTheme: ACUIThemeData.dark(),
          home: Center(
            child: ACUIButton(
              onPressed: () => taps++,
              child: const Text('Silent'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Silent'));
      await tester.pump();
      expect(taps, 1);
    });

    testWidgets('disabled config blocks every sound', (tester) async {
      final player = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          Center(
            child: ACUIButton(
              onPressed: () {},
              child: const Text('Muted'),
            ),
          ),
          sounds: ACUISoundConfig(
            player: player,
            enabled: false,
            throttle: Duration.zero,
          ),
        ),
      );
      await tester.tap(find.text('Muted'));
      await tester.pump();
      expect(player.played, isEmpty);
    });

    testWidgets('hover sounds are opt-in via playOnHover', (tester) async {
      final muted = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          Center(
            child: ACUIButton(
              onPressed: () {},
              child: const Text('Hover'),
            ),
          ),
          sounds: ACUISoundConfig(player: muted, throttle: Duration.zero),
        ),
      );
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Hover')));
      await tester.pump();
      expect(muted.played, isEmpty);

      final player = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          Center(
            child: ACUIButton(
              onPressed: () {},
              child: const Text('Hover'),
            ),
          ),
          sounds: ACUISoundConfig(
            player: player,
            playOnHover: true,
            throttle: Duration.zero,
          ),
        ),
      );
      await gesture.moveTo(Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Hover')));
      await tester.pump();
      expect(player.played, [ACUISound.hover]);
    });

    testWidgets('throttles repeated triggers of the same sound', (
      tester,
    ) async {
      final player = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          Center(
            child: ACUIButton(
              onPressed: () {},
              child: const Text('Tap'),
            ),
          ),
          sounds: ACUISoundConfig(
            player: player,
            throttle: const Duration(milliseconds: 120),
          ),
        ),
      );
      await tester.tap(find.text('Tap'));
      await tester.pump();
      await tester.tap(find.text('Tap'));
      await tester.pump(const Duration(milliseconds: 30));
      expect(player.played, [ACUISound.tap]);

      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 150)),
      );
      await tester.tap(find.text('Tap'));
      await tester.pump();
      expect(player.played, [ACUISound.tap, ACUISound.tap]);
    });

    testWidgets('player errors are reported instead of crashing', (
      tester,
    ) async {
      final errors = <FlutterErrorDetails>[];
      final previous = FlutterError.onError;
      FlutterError.onError = errors.add;
      addTearDown(() => FlutterError.onError = previous);

      await tester.pumpWidget(
        _wrapSounds(
          Center(
            child: ACUIButton(
              onPressed: () {},
              child: const Text('Broken'),
            ),
          ),
          sounds: ACUISoundConfig(
            player: _ThrowingSoundPlayer(),
            throttle: Duration.zero,
          ),
        ),
      );
      await tester.tap(find.text('Broken'));
      await tester.pump();
      expect(errors, hasLength(1));
      expect(errors.single.library, 'animal_crossing_ui');
    });
  });

  group('Component sound triggers', () {
    Future<_RecordingSoundPlayer> pumpWithSound(
      WidgetTester tester,
      Widget child, {
      bool playOnHover = false,
    }) async {
      final player = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          child,
          sounds: ACUISoundConfig(
            player: player,
            playOnHover: playOnHover,
            throttle: Duration.zero,
          ),
        ),
      );
      return player;
    }

    testWidgets('buttons, cards and tags use tap; disabled stays silent', (
      tester,
    ) async {
      final player = await pumpWithSound(
        tester,
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ACUIButton(onPressed: () {}, child: const Text('Go')),
              ACUIButton(
                onPressed: () {},
                disabled: true,
                child: const Text('Off'),
              ),
              ACUICard(onTap: () {}, child: const Text('Card')),
              ACUITag(label: const Text('Tag'), onTap: () {}),
            ],
          ),
        ),
      );
      await tester.tap(find.text('Off'), warnIfMissed: false);
      await tester.pump();
      expect(player.played, isEmpty);

      await tester.tap(find.text('Go'));
      await tester.pump();
      await tester.tap(find.text('Card'));
      await tester.pump();
      await tester.tap(find.text('Tag'));
      await tester.pump();
      expect(player.played, [
        ACUISound.tap,
        ACUISound.tap,
        ACUISound.tap,
      ]);
    });

    testWidgets('button keyboard activation emits a single tap', (
      tester,
    ) async {
      final player = await pumpWithSound(
        tester,
        Center(
          child: ACUIButton(onPressed: () {}, child: const Text('Key')),
        ),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.sendKeyUpEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(player.played, [ACUISound.tap]);
    });

    testWidgets('selection controls emit toggle/select', (tester) async {
      var checked = false;
      var switched = false;
      var radio = 'a';
      final player = await pumpWithSound(
        tester,
        StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ACUICheckbox(
                value: checked,
                label: const Text('Check'),
                onChanged: (v) => setState(() => checked = v),
              ),
              ACUISwitch(
                value: switched,
                onChanged: (v) => setState(() => switched = v),
              ),
              ACUIRadio<String>(
                value: 'a',
                groupValue: radio,
                label: const Text('A'),
                onChanged: (v) => setState(() => radio = v!),
              ),
              ACUIRadio<String>(
                value: 'b',
                groupValue: radio,
                label: const Text('B'),
                onChanged: (v) => setState(() => radio = v!),
              ),
            ],
          ),
        ),
      );
      await tester.tap(find.text('Check'));
      await tester.pump();
      await tester.tap(find.byType(ACUISwitch));
      await tester.pump();
      await tester.tap(find.text('B'));
      await tester.pump();
      expect(player.played, [
        ACUISound.toggle,
        ACUISound.toggle,
        ACUISound.select,
      ]);
    });

    testWidgets('list tiles, tabs and star rating emit select', (tester) async {
      var tab = 0;
      final player = await pumpWithSound(
        tester,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ACUIListTile(title: const Text('Row'), onTap: () {}),
            ACUITabBar(
              tabs: const ['One', 'Two'],
              currentIndex: tab,
              onTabSelected: (i) => tab = i,
            ),
            ACUIStarRating(rating: 2, onRatingChanged: (_) {}),
          ],
        ),
      );
      await tester.tap(find.text('Row'));
      await tester.pump();
      await tester.tap(find.text('Two'));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('star_3')));
      await tester.pump();
      expect(player.played, [
        ACUISound.select,
        ACUISound.select,
        ACUISound.select,
      ]);
    });

    testWidgets('expansion panel emits open then close', (tester) async {
      final player = await pumpWithSound(
        tester,
        const Align(
          alignment: Alignment.topLeft,
          child: ACUIExpansionPanel(
            title: 'Details',
            content: Text('Body'),
          ),
        ),
      );
      await tester.tap(find.text('Details'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Details'));
      await tester.pumpAndSettle();
      expect(player.played, [ACUISound.open, ACUISound.close]);
    });

    testWidgets('text field clear emits select', (tester) async {
      final controller = TextEditingController(text: 'Hello');
      addTearDown(controller.dispose);
      final player = await pumpWithSound(
        tester,
        Center(
          child: SizedBox(
            width: 320,
            child: ACUITextField(
              controller: controller,
              allowClear: true,
            ),
          ),
        ),
      );
      await tester.tap(find.text('×'));
      await tester.pump();
      expect(controller.text, isEmpty);
      expect(player.played, [ACUISound.select]);
    });

    testWidgets('game widgets emit tap, reward and bell', (tester) async {
      var rating = 0.0;
      var count = 0;
      final player = await pumpWithSound(
        tester,
        StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ACUIFruitCounter(
                fruitType: FruitType.apple,
                count: 2,
                onIncrement: () => setState(() => count++),
              ),
              ACUIAchievementBadge(
                title: 'First Steps',
                description: 'Arrive on the island',
                onTap: () {},
              ),
              ACUIStarRating(
                rating: rating,
                onRatingChanged: (v) => setState(() => rating = v),
              ),
            ],
          ),
        ),
      );
      await tester.tap(find.text('+'));
      await tester.pump();
      await tester.tap(find.text('First Steps'));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('star_1')));
      await tester.pump();
      expect(count, 1);
      expect(player.played, [
        ACUISound.tap,
        ACUISound.reward,
        ACUISound.select,
      ]);

      final bellPlayer = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          const ACUIBellCounter(amount: 45000),
          sounds: ACUISoundConfig(player: bellPlayer, throttle: Duration.zero),
        ),
      );
      bellPlayer.played.clear();
      await tester.pumpWidget(
        _wrapSounds(
          const ACUIBellCounter(amount: 90000),
          sounds: ACUISoundConfig(player: bellPlayer, throttle: Duration.zero),
        ),
      );
      await tester.pump();
      expect(bellPlayer.played, [ACUISound.bell]);
    });

    testWidgets('dialogs emit open and close sounds', (tester) async {
      final player = _RecordingSoundPlayer();
      await tester.pumpWidget(
        _wrapSounds(
          Builder(
            builder: (context) => Center(
              child: ACUIButton(
                onPressed: () {
                  unawaited(
                    showACUIDialog<void>(
                      context: context,
                      builder: (dialogContext) => ACUIDialog(
                        title: const Text('Island'),
                        content: const Text('Hello'),
                        onClose: () => Navigator.of(dialogContext).pop(),
                      ),
                    ),
                  );
                },
                child: const Text('Open dialog'),
              ),
            ),
          ),
          sounds: ACUISoundConfig(player: player, throttle: Duration.zero),
        ),
      );
      await tester.tap(find.text('Open dialog'));
      await tester.pumpAndSettle();
      expect(player.played, [ACUISound.tap, ACUISound.open]);

      await tester.tap(find.byType(ACUIDialogCloseButton));
      await tester.pumpAndSettle();
      expect(player.played.last, ACUISound.close);
    });
  });
}

class _ThrowingSoundPlayer implements ACUISoundPlayer {
  @override
  Future<void> play(ACUISound sound) async {
    throw StateError('audio backend failed');
  }
}
