import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_helpers.dart';

void main() {
  group('ACUITextField', () {
    testWidgets('renders placeholder and accepts text', (tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        wrapApp(
          ACUITextField(controller: controller, placeholder: 'Island name'),
        ),
      );
      expect(find.text('Island name'), findsOneWidget);
      await tester.enterText(find.byType(EditableText), 'Mango');
      await tester.pump();
      expect(controller.text, 'Mango');
      expect(find.text('Island name'), findsNothing);
    });

    testWidgets('allowClear clears the value', (tester) async {
      final controller = TextEditingController(text: 'Bells');
      await tester.pumpWidget(
        wrapApp(ACUITextField(controller: controller, allowClear: true)),
      );
      expect(find.text('×'), findsOneWidget);
      await tester.tap(find.text('×'));
      await tester.pump();
      expect(controller.text, isEmpty);
    });

    testWidgets('error status uses a red bottom shadow and no outline', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          const ACUITextField(
            placeholder: 'Error',
            status: ACUITextFieldStatus.error,
          ),
        ),
      );
      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.border, isNull);
      expect(decoration.boxShadow!.single.color, ACUIColors.errorActive);
      expect(decoration.boxShadow!.single.offset, const Offset(0, 3));
    });

    testWidgets('default input has no shadow, shadow prop adds bottom edge', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          const Column(
            children: [
              ACUITextField(placeholder: 'Plain'),
              ACUITextField(placeholder: 'Elevated', shadow: true),
            ],
          ),
        ),
      );
      final containers = tester
          .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
          .toList();
      final plain = containers[0].decoration! as BoxDecoration;
      final elevated = containers[1].decoration! as BoxDecoration;
      expect(plain.border, isNull);
      expect(plain.boxShadow, isEmpty);
      expect(elevated.border, isNull);
      expect(elevated.boxShadow!.single.color, ACUIColors.shadowInput);
      expect(elevated.boxShadow!.single.offset, const Offset(0, 3));
    });

    testWidgets('focus paints yellow bottom shadow and glow', (tester) async {
      await tester.pumpWidget(
        wrapApp(const ACUITextField(placeholder: 'Focus me')),
      );
      await tester.tap(find.byType(EditableText));
      await tester.pumpAndSettle();
      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.border, isNull);
      expect(decoration.boxShadow, hasLength(2));
      expect(decoration.boxShadow!.first.color, ACUIColors.focusYellowDark);
      expect(decoration.boxShadow!.first.offset, const Offset(0, 3));
      expect(decoration.boxShadow!.last.spreadRadius, 3);
    });
  });
}
