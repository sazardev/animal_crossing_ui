import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_helpers.dart';

void main() {
  group('ACUIButton', () {
    testWidgets('primary button renders the 3D game shadow and fires taps', (
      tester,
    ) async {
      var tapped = 0;
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUIButton(
              onPressed: () => tapped++,
              child: const Text('Confirm'),
            ),
          ),
        ),
      );
      expect(find.text('Confirm'), findsOneWidget);
      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).first,
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.boxShadow!.single.offset, const Offset(0, 5));
      expect(decoration.boxShadow!.single.color, ACUIColors.shadowButton);
      expect(decoration.color, ACUIColors.background);
      expect(decoration.borderRadius, BorderRadius.circular(50));

      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();
      expect(tapped, 1);
    });

    testWidgets('secondary button uses soft shadow and tan border', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUIButton(
              variant: ACUIButtonVariant.secondary,
              onPressed: () {},
              child: const Text('Cancel'),
            ),
          ),
        ),
      );
      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).first,
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.boxShadow!.single.offset, const Offset(0, 2));
      expect(decoration.color, ACUIColors.background);
      expect((decoration.border! as Border).top.color, ACUIColors.border);
    });

    testWidgets('disabled button is not tappable and fades', (tester) async {
      var tapped = 0;
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUIButton(
              onPressed: () => tapped++,
              disabled: true,
              child: const Text('Disabled'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Disabled'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(tapped, 0);
      final opacity = tester.widget<Opacity>(find.byType(Opacity).first);
      expect(opacity.opacity, 0.5);
    });

    testWidgets('danger primary button paints error colors', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUIButton(
              danger: true,
              onPressed: () {},
              child: const Text('Delete'),
            ),
          ),
        ),
      );
      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).first,
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, ACUIColors.error);
      expect(decoration.boxShadow!.single.color, ACUIColors.errorActive);
    });
  });

  testWidgets('disabled primary button drops its 3D shadow', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUIButton(
            onPressed: () {},
            disabled: true,
            child: const Text('Off'),
          ),
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.boxShadow, isEmpty);
  });

  testWidgets('custom color fills the button with readable contrast', (
    tester,
  ) async {
    const fill = Color(0xFFF7CD67);
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUIButton(
            onPressed: () {},
            color: fill,
            child: const Text('Custom'),
          ),
        ),
      ),
    );
    final decoration =
        tester
                .widget<AnimatedContainer>(find.byType(AnimatedContainer))
                .decoration!
            as BoxDecoration;
    expect(decoration.color, fill);
    final style = tester
        .widget<DefaultTextStyle>(
          find
              .descendant(
                of: find.byType(ACUIButton),
                matching: find.byType(DefaultTextStyle),
              )
              .first,
        )
        .style;
    expect(style.color, isNotNull);
    expect(acuiContrastRatio(style.color!, fill), greaterThanOrEqualTo(4.5));
  });

  testWidgets('secondary and text variants honor custom colors', (
    tester,
  ) async {
    const fill = Color(0xFF889DF0);
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ACUIButton(
                onPressed: () {},
                variant: ACUIButtonVariant.secondary,
                color: fill,
                child: const Text('Outlined'),
              ),
              ACUIButton(
                onPressed: () {},
                variant: ACUIButtonVariant.dashed,
                color: fill,
                child: const Text('Dashed'),
              ),
              ACUIButton(
                onPressed: () {},
                variant: ACUIButtonVariant.text,
                color: fill,
                child: const Text('Text'),
              ),
            ],
          ),
        ),
      ),
    );
    final containers = tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .toList();
    expect((containers[0].decoration! as BoxDecoration).color, fill);
    expect((containers[1].decoration! as BoxDecoration).color, fill);
    final text = tester.widget<Text>(find.text('Text'));
    expect(text.style, isNull);
    final textStyle = tester
        .widget<DefaultTextStyle>(
          find
              .ancestor(
                of: find.text('Text'),
                matching: find.byType(DefaultTextStyle),
              )
              .first,
        )
        .style;
    expect(textStyle.color, fill);
  });

  testWidgets('loading primary uses the teal loading surface and 4px border', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUIButton(
            loading: true,
            onPressed: () {},
            child: const Text('Saving'),
          ),
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.color, ACUIReferenceColors.buttonLoading);
    expect(decoration.boxShadow, isEmpty);
    final border = decoration.border! as Border;
    expect(border.top.color, ACUIReferenceColors.buttonLoadingBorder);
    expect(border.top.width, 4);
  });

  testWidgets('danger loading uses the error surface', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUIButton(
            loading: true,
            danger: true,
            onPressed: () {},
            child: const Text('Deleting'),
          ),
        ),
      ),
    );
    final decoration =
        tester
                .widget<AnimatedContainer>(find.byType(AnimatedContainer))
                .decoration!
            as BoxDecoration;
    expect(decoration.color, ACUIColors.error);
    expect(decoration.boxShadow, isEmpty);
  });
}
