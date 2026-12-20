import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_helpers.dart';

void main() {
  group('Overlays', () {
    testWidgets('dialog uses blob clip for game variant and handles actions', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          const ACUIAlert(
            title: 'Go home?',
            message: 'Your progress is saved.',
            cancelText: 'Stay',
            confirmText: 'Go',
          ),
        ),
      );
      expect(find.text('Go home?'), findsOneWidget);
      expect(find.byType(ClipPath), findsOneWidget);
    });

    testWidgets('dialog box types message with name ribbon', (tester) async {
      var completed = false;
      await tester.pumpWidget(
        wrapApp(
          ACUIDialogBox(
            message: 'Hello there!',
            character: 'Isabelle',
            textSpeed: TextSpeed.fast,
            onComplete: () => completed = true,
          ),
        ),
      );
      expect(find.text('Isabelle'), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      expect(completed, isTrue);
      expect(find.text('Hello there!'), findsOneWidget);
    });

    testWidgets('dropdown opens butter-yellow menu and selects', (
      tester,
    ) async {
      String? value;
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => Center(
              child: ACUIDropdown<String>(
                value: value,
                hint: const Text('Pick fruit'),
                onChanged: (v) => setState(() => value = v),
                items: const [
                  ACUIDropdownItem(value: 'apple', child: Text('Apple')),
                  ACUIDropdownItem(value: 'pear', child: Text('Pear')),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Pick fruit'));
      await tester.pumpAndSettle();
      expect(find.text('Pear'), findsOneWidget);
      await tester.tap(find.text('Pear'));
      await tester.pumpAndSettle();
      expect(value, 'pear');
    });

    testWidgets('alert route returns confirmation', (tester) async {
      bool? result;
      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => Center(
              child: ACUIButton(
                onPressed: () async {
                  result = await showACUIDialog<bool>(
                    context: context,
                    builder: (_) => ACUIDialog(
                      title: const Text('Confirm'),
                      content: const Text('Proceed?'),
                      onClose: () {},
                      actions: [
                        ACUIModalButton(
                          label: 'Cancel',
                          onPressed: () => Navigator.of(context).pop(false),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Confirm'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(result, isFalse);
    });

    testWidgets('dialog actions wrap on narrow widths', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          ACUIDialog(
            title: const Text('Island invitation'),
            content: const Text('Come over for tea?'),
            actions: [
              ACUIModalButton(label: 'Decline', onPressed: () {}),
              ACUIModalButton(
                label: 'Visit',
                primary: true,
                onPressed: () {},
              ),
            ],
          ),
          size: const Size(320, 600),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.text('Decline'), findsOneWidget);
      expect(find.text('Visit'), findsOneWidget);
    });
  });

  group('Additional interactions', () {
    testWidgets('tooltip appears on hover after wait duration', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const Center(
            child: ACUITooltip(
              message: 'Island tip',
              waitDuration: Duration(milliseconds: 100),
              child: SizedBox(width: 120, height: 40, child: Text('Hover me')),
            ),
          ),
        ),
      );
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(find.text('Hover me')));
      await tester.pump();
      expect(find.text('Island tip'), findsNothing);
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Island tip'), findsOneWidget);
      await gesture.moveTo(const Offset(1, 1));
      await tester.pump(const Duration(milliseconds: 350));
    });

    testWidgets('card onTap fires and hoverable lifts', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUICard(
              hoverable: true,
              onTap: () => tapped = true,
              child: const Text('Tap card'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Tap card'));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
    });

    testWidgets('banner dismiss button calls onDismiss', (tester) async {
      var dismissed = false;
      await tester.pumpWidget(
        wrapApp(
          ACUIBanner(
            message: 'Warning',
            type: ACUIBannerType.warning,
            onDismiss: () => dismissed = true,
          ),
        ),
      );
      await tester.tap(find.text('×'));
      expect(dismissed, isTrue);
    });

    testWidgets('empty state action button works', (tester) async {
      var pressed = false;
      await tester.pumpWidget(
        wrapApp(
          ACUIEmptyState(
            title: 'Nothing here',
            message: 'Try again later',
            actionLabel: 'Retry',
            action: () => pressed = true,
          ),
        ),
      );
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(pressed, isTrue);
    });

    testWidgets('bottom navigation bar selects items', (tester) async {
      var index = 0;
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => ACUIBottomNavigationBar(
              currentIndex: index,
              onTap: (i) => setState(() => index = i),
              items: const [
                ACUIBottomNavigationBarItem(label: 'Home'),
                ACUIBottomNavigationBarItem(label: 'Island'),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('Island'));
      await tester.pumpAndSettle();
      expect(index, 1);
    });

    testWidgets('circular progress indicator renders painter', (tester) async {
      await tester.pumpWidget(
        wrapApp(const Center(child: ACUIProgressIndicator(value: 0.5))),
      );
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('switch handle stays inside the track', (tester) async {
      await tester.pumpWidget(
        wrapApp(Center(child: ACUISwitch(value: true, onChanged: (_) {}))),
      );
      final positioned = tester.widget<AnimatedPositioned>(
        find.byType(AnimatedPositioned),
      );
      expect(positioned.left! + positioned.width!, lessThan(52));
    });
  });

  testWidgets('alert confirm button keeps readable contrast on yellow', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        const Center(
          child: ACUIAlert(
            title: 'Delete?',
            message: 'This cannot be undone.',
            confirmColor: ACUIColors.warning,
          ),
        ),
      ),
    );
    final label = tester.widget<Text>(find.text('OK'));
    final color = label.style!.color!;
    expect(
      acuiContrastRatio(color, ACUIColors.warning),
      greaterThanOrEqualTo(4.5),
    );
  });

  testWidgets('dropdown opens and selects with keyboard navigation', (
    tester,
  ) async {
    String? value = 'apple';
    await tester.pumpWidget(
      wrapApp(
        StatefulBuilder(
          builder: (context, setState) => Center(
            child: ACUIDropdown<String>(
              value: value,
              onChanged: (v) => setState(() => value = v),
              items: const [
                ACUIDropdownItem(value: 'apple', child: Text('Apple')),
                ACUIDropdownItem(value: 'pear', child: Text('Pear')),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Pear'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(value, 'pear');
  });

  testWidgets('tooltip renders inside the viewport near its target', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        const Center(
          child: ACUITooltip(
            message: 'Island tip',
            waitDuration: Duration.zero,
            child: SizedBox(width: 120, height: 40, child: Text('Hover me')),
          ),
        ),
      ),
    );
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(find.text('Hover me')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 300));
    final tip = tester.getRect(find.text('Island tip'));
    expect(tip.left, greaterThanOrEqualTo(0));
    expect(tip.top, greaterThanOrEqualTo(0));
    expect(tip.right, lessThanOrEqualTo(800));
    expect(tip.bottom, lessThanOrEqualTo(600));
    expect(tip.width, lessThan(240));
  });
}
