import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_helpers.dart';

void main() {
  group('Selection controls', () {
    testWidgets('checkbox toggles and shows checkmark', (tester) async {
      var value = false;
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => ACUICheckbox(
              value: value,
              label: const Text('Audio'),
              onChanged: (v) => setState(() => value = v),
            ),
          ),
        ),
      );
      expect(find.text('Audio'), findsOneWidget);
      await tester.tap(find.text('Audio'));
      await tester.pumpAndSettle();
      expect(value, isTrue);
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('radio selects value', (tester) async {
      var groupValue = 'a';
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIRadio<String>(
                  value: 'a',
                  groupValue: groupValue,
                  label: const Text('A'),
                  onChanged: (v) => setState(() => groupValue = v!),
                ),
                ACUIRadio<String>(
                  value: 'b',
                  groupValue: groupValue,
                  label: const Text('B'),
                  onChanged: (v) => setState(() => groupValue = v!),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('B'));
      await tester.pumpAndSettle();
      expect(groupValue, 'b');
    });

    testWidgets('switch toggles with reference colors', (tester) async {
      var value = false;
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => ACUISwitch(
              value: value,
              onChanged: (v) => setState(() => value = v),
            ),
          ),
        ),
      );
      var container = tester.widget<AnimatedContainer>(
        find
            .descendant(
              of: find.byType(ACUISwitch),
              matching: find.byType(AnimatedContainer),
            )
            .first,
      );
      var decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, const Color(0xFFD4C9B4));
      expect((decoration.border! as Border).top.color, ACUIColors.border);

      await tester.tap(find.byType(ACUISwitch));
      await tester.pumpAndSettle();
      expect(value, isTrue);
      container = tester.widget<AnimatedContainer>(
        find
            .descendant(
              of: find.byType(ACUISwitch),
              matching: find.byType(AnimatedContainer),
            )
            .first,
      );
      decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, const Color(0xFF86D67A));
      expect((decoration.border! as Border).top.color, ACUIColors.success);
    });
  });

  testWidgets('switch handle stays inside the track in every state', (
    tester,
  ) async {
    Future<void> pumpSwitch({
      required bool value,
      double width = 52,
      double height = 28,
    }) async {
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUISwitch(
              value: value,
              width: width,
              height: height,
              onChanged: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    for (final small in [false, true]) {
      final width = small ? 38.0 : 52.0;
      final height = small ? 20.0 : 28.0;
      await pumpSwitch(value: false, width: width, height: height);
      var pos = tester.widget<AnimatedPositioned>(
        find.descendant(
          of: find.byType(ACUISwitch),
          matching: find.byType(AnimatedPositioned),
        ),
      );
      final offLeft = pos.left!;
      final offWidth = pos.width!;
      final offTop = pos.top!;
      final offHeight = pos.height!;
      expect(offLeft, greaterThanOrEqualTo(0));
      expect(offLeft + offWidth, lessThanOrEqualTo(width));
      expect(offTop, greaterThanOrEqualTo(0));
      expect(offTop + offHeight, lessThanOrEqualTo(height));

      await pumpSwitch(value: true, width: width, height: height);
      pos = tester.widget<AnimatedPositioned>(
        find.descendant(
          of: find.byType(ACUISwitch),
          matching: find.byType(AnimatedPositioned),
        ),
      );
      final onLeft = pos.left!;
      final onWidth = pos.width!;
      final onTop = pos.top!;
      final onHeight = pos.height!;
      expect(onLeft, greaterThan(offLeft));
      expect(onLeft, greaterThanOrEqualTo(0));
      expect(onLeft + onWidth, lessThanOrEqualTo(width));
      expect(onTop, greaterThanOrEqualTo(0));
      expect(onTop + onHeight, lessThanOrEqualTo(height));
    }
  });

  testWidgets('checkbox follows the active theme primary color', (
    tester,
  ) async {
    const customPrimary = Color(0xFFE67E22);
    final theme = ACUIThemeData.light().copyWith(
      primaryColor: customPrimary,
      primaryActiveColor: const Color(0xFFC46612),
    );
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUICheckbox(value: true, onChanged: (_) {}),
        ),
        theme: theme,
      ),
    );
    final box = tester.widget<AnimatedContainer>(
      find.descendant(
        of: find.byType(ACUICheckbox),
        matching: find.byType(AnimatedContainer),
      ),
    );
    expect((box.decoration! as BoxDecoration).color, customPrimary);
  });
}
