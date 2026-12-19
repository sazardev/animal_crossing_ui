import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_helpers.dart';

void main() {
  group('Display components', () {
    testWidgets('ACUITag variants and close work', (tester) async {
      var closed = false;
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUITag(
              label: const Text('New'),
              variant: ACUITagVariant.solid,
              islandColor: ACUIIslandColor.appTeal,
              closable: true,
              onClose: () => closed = true,
            ),
          ),
        ),
      );
      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, const Color(0xFF82D5BB));
      expect(decoration.borderRadius, BorderRadius.circular(16));
      await tester.tap(find.text('×'));
      expect(closed, isTrue);
    });

    testWidgets('ACUIBadge standalone and count', (tester) async {
      await tester.pumpWidget(
        wrapApp(const Center(child: ACUIBadge(label: '12', standalone: true))),
      );
      expect(find.text('12'), findsOneWidget);
      final container = tester
          .widgetList<Container>(find.byType(Container))
          .firstWhere(
            (c) =>
                c.decoration is BoxDecoration &&
                (c.decoration! as BoxDecoration).color ==
                    const Color(0xFFFC736D),
          );
      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(999));
    });

    testWidgets('ACUILinearProgress fills by value and shows label', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(const ACUILinearProgress(value: 0.6, showLabel: true)),
      );
      await tester.pumpAndSettle();
      expect(find.text('60%'), findsOneWidget);
      final fraction = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fraction.widthFactor, closeTo(0.6, 0.001));
    });

    testWidgets('ACUIExpansionPanel expands its content', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const ACUIExpansionPanel(
            title: 'How to fish?',
            content: Text('Use the rod!'),
          ),
        ),
      );
      expect(find.text('Use the rod!'), findsOneWidget);
      await tester.tap(find.text('How to fish?'));
      await tester.pumpAndSettle();
      final sizeTransition = tester.widget<SizeTransition>(
        find.byType(SizeTransition),
      );
      expect(sizeTransition.sizeFactor.value, 1.0);
    });
  });

  testWidgets('ACUITag onClose alone shows a remove button', (tester) async {
    var closed = false;
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUITag(
            label: const Text('Removable'),
            onClose: () => closed = true,
          ),
        ),
      ),
    );
    expect(find.text('×'), findsOneWidget);
    await tester.tap(find.text('×'));
    expect(closed, isTrue);
  });

  group('Dates, tabs and titles', () {
    testWidgets('tabs select and style active pill', (tester) async {
      var index = 0;
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => ACUITabBar(
              tabs: const ['Home', 'Island'],
              currentIndex: index,
              onTabSelected: (i) => setState(() => index = i),
            ),
          ),
        ),
      );
      final firstActive = tester.widget<AnimatedContainer>(
        find
            .ancestor(
              of: find.text('Home'),
              matching: find.byType(AnimatedContainer),
            )
            .first,
      );
      expect(
        (firstActive.decoration! as BoxDecoration).color,
        const Color(0xFF0CC0B5),
      );
      await tester.tap(find.text('Island'));
      await tester.pumpAndSettle();
      expect(index, 1);
    });

    testWidgets('ACUITitle ribbon renders text', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const Center(
            child: ACUITitle('Animal Island', size: ACUITitleSize.large),
          ),
        ),
      );
      expect(find.text('Animal Island'), findsWidgets);
    });

    testWidgets('ACUIDivider styles', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const Column(
            children: [
              ACUIDivider(),
              ACUIDivider(style: ACUIDividerStyle.waveYellow),
            ],
          ),
        ),
      );
      expect(find.byType(ACUIDivider), findsNWidgets(2));
    });

    testWidgets('ACUIStarRating updates rating', (tester) async {
      var rating = 0.0;
      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => ACUIStarRating(
              rating: rating,
              onRatingChanged: (v) => setState(() => rating = v),
            ),
          ),
        ),
      );
      await tester.tap(find.byType(GestureDetector).at(2));
      await tester.pumpAndSettle();
      expect(rating, 3);
    });
  });

  testWidgets('tab bar follows the active theme primary color', (
    tester,
  ) async {
    const customPrimary = Color(0xFFE67E22);
    final theme = ACUIThemeData.light().copyWith(
      primaryColor: customPrimary,
      primaryActiveColor: const Color(0xFFC46612),
    );
    await tester.pumpWidget(
      wrapApp(
        ACUITabBar(
          tabs: const ['Home', 'Island'],
          currentIndex: 0,
          onTabSelected: (_) {},
        ),
        theme: theme,
      ),
    );
    final active = tester.widget<AnimatedContainer>(
      find
          .ancestor(
            of: find.text('Home'),
            matching: find.byType(AnimatedContainer),
          )
          .first,
    );
    expect((active.decoration! as BoxDecoration).color, customPrimary);
  });

  testWidgets('tab bar supports arrow-key navigation', (tester) async {
    var index = 0;
    await tester.pumpWidget(
      wrapApp(
        StatefulBuilder(
          builder: (context, setState) => ACUITabBar(
            tabs: const ['First', 'Second', 'Third'],
            currentIndex: index,
            onTabSelected: (i) => setState(() => index = i),
          ),
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(index, 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await tester.pump();
    expect(index, 2);
  });

  testWidgets('table shell has no solid border by default', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        ACUITable<String>(
          rows: const ['Apple'],
          columns: const [ACUITableColumn(key: 'name', label: 'Name')],
          rowBuilder: (row, column) => row,
        ),
      ),
    );
    final containers = tester.widgetList<Container>(
      find.descendant(
        of: find.byType(ACUITable<String>),
        matching: find.byType(Container),
      ),
    );
    final shell = containers.firstWhere(
      (c) =>
          c.decoration is BoxDecoration && c.padding == const EdgeInsets.all(6),
    );
    expect((shell.decoration! as BoxDecoration).border, isNull);
  });
}
