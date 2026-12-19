import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_helpers.dart';

void main() {
  group('ACUICard', () {
    testWidgets('standard card uses cream surface and 20px radius', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(const ACUICard(child: Text('Hello island'))),
      );
      final container = tester
          .widgetList<AnimatedContainer>(
            find.descendant(
              of: find.byType(ACUICard),
              matching: find.byType(AnimatedContainer),
            ),
          )
          .firstWhere((c) => c.decoration != null);
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, ACUIColors.backgroundContent);
      expect(decoration.borderRadius, BorderRadius.circular(20));
    });

    testWidgets('pattern card applies island palette and dot painter', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          const ACUICard(
            variant: ACUICardVariant.pattern,
            islandColor: ACUIIslandColor.appPink,
            child: Text('Pattern'),
          ),
        ),
      );
      final customPaint = tester.widget<CustomPaint>(
        find
            .descendant(
              of: find.byType(ACUICard),
              matching: find.byType(CustomPaint),
            )
            .first,
      );
      final painter = customPaint.painter! as ACUIDotsPainter;
      expect(painter.backgroundColor, const Color(0xFFFDE4E8));
      expect(find.text('Pattern'), findsOneWidget);
    });

    testWidgets('palette card uses solid color and foreground', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const ACUICard(
            islandColor: ACUIIslandColor.appYellow,
            child: Text('Island app'),
          ),
        ),
      );
      final container = tester
          .widgetList<AnimatedContainer>(
            find.descendant(
              of: find.byType(ACUICard),
              matching: find.byType(AnimatedContainer),
            ),
          )
          .firstWhere((c) => c.decoration != null);
      expect(
        (container.decoration! as BoxDecoration).color,
        const Color(0xFFF7CD67),
      );
    });
  });

  testWidgets('standard card follows custom theme content surface', (
    tester,
  ) async {
    const customSurface = Color(0xFFF1E4CC);
    final theme = ACUIThemeData.light().copyWith(
      contentColor: customSurface,
    );
    await tester.pumpWidget(
      wrapApp(const ACUICard(child: Text('Themed')), theme: theme),
    );
    final container = tester
        .widgetList<AnimatedContainer>(
          find.descendant(
            of: find.byType(ACUICard),
            matching: find.byType(AnimatedContainer),
          ),
        )
        .firstWhere((c) => c.decoration != null);
    expect(
      (container.decoration! as BoxDecoration).color,
      customSurface,
    );
  });
}
