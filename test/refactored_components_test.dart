import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_helpers.dart';

void main() {
  group('Navigation & layout refactors', () {
    testWidgets('drawer renders sections and handles item taps', (
      tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        wrapApp(
          ACUIDrawer(
            header: const ACUIDrawerHeader(child: Text('Island')),
            sections: [
              ACUIDrawerSection(
                title: 'Menu',
                items: [
                  const ACUIDrawerItem(title: 'Home', isSelected: true),
                  ACUIDrawerItem(
                    title: 'Settings',
                    subtitle: 'Preferences',
                    onTap: () => tapped = true,
                  ),
                ],
              ),
            ],
            footer: const Text('v1.0'),
          ),
        ),
      );
      expect(find.text('Island'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Preferences'), findsOneWidget);

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
    });

    testWidgets('scaffold builds app bar and simple content', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const ACUIScaffold(
            type: ACUIScaffoldType.simple,
            title: 'Island Home',
            child: Text('Scaffold body'),
          ),
        ),
      );
      expect(find.text('Island Home'), findsOneWidget);
      expect(find.text('Scaffold body'), findsOneWidget);
    });

    testWidgets('scaffold withDrawer scrolls tall content on short viewports', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          SizedBox(
            height: 320,
            child: ACUIScaffold(
              type: ACUIScaffoldType.withDrawer,
              title: 'Island Home',
              drawer: ACUIDrawer(
                sections: [
                  ACUIDrawerSection(
                    items: [
                      ACUIDrawerItem(title: 'Home', onTap: () {}),
                    ],
                  ),
                ],
              ),
              child: Column(
                children: [
                  for (var i = 0; i < 20; i++)
                    SizedBox(height: 40, child: Text('Row $i')),
                ],
              ),
            ),
          ),
          size: const Size(360, 600),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Row 0'), findsOneWidget);
    });

    testWidgets('menu opens and returns selected value', (tester) async {
      String? selected;
      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => Center(
              child: ACUIButton(
                onPressed: () async {
                  selected = await showACUIMenu<String>(
                    context: context,
                    position: const Offset(40, 80),
                    items: const [
                      ACUIMenuItem(label: 'Copy', value: 'copy'),
                      ACUIMenuItem(label: 'Paste', value: 'paste'),
                    ],
                  );
                },
                child: const Text('Open menu'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open menu'));
      await tester.pumpAndSettle();
      expect(find.text('Copy'), findsOneWidget);
      await tester.tap(find.text('Paste'));
      await tester.pumpAndSettle();
      expect(selected, 'paste');
    });
  });

  group('Pickers refactors', () {
    testWidgets('date picker opens dialog and confirms initial date', (
      tester,
    ) async {
      DateTime? picked;
      final initial = DateTime(2026, 5, 15);
      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => Center(
              child: ACUIButton(
                onPressed: () async {
                  picked = await showACUIDatePicker(
                    context: context,
                    initialDate: initial,
                  );
                },
                child: const Text('Pick date'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Pick date'));
      await tester.pumpAndSettle();
      expect(find.text('May 2026'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(picked, initial);
    });

    testWidgets('time picker opens dialog and confirms initial time', (
      tester,
    ) async {
      TimeOfDay? picked;
      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => Center(
              child: ACUIButton(
                onPressed: () async {
                  picked = await showACUITimePicker(
                    context: context,
                    initialTime: const TimeOfDay(hour: 9, minute: 30),
                  );
                },
                child: const Text('Pick time'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Pick time'));
      await tester.pumpAndSettle();
      expect(find.text('Select Time'), findsOneWidget);
      expect(find.text('09'), findsOneWidget);
      expect(find.text('30'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(picked?.hour, 9);
      expect(picked?.minute, 30);
    });
  });

  group('Data & feedback refactors', () {
    testWidgets('data table paginates rows', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          ACUIDataTable<String>(
            rows: const ['A1', 'A2', 'A3', 'A4', 'A5', 'A6', 'A7'],
            columns: const [ACUITableColumn(key: 'name', label: 'Name')],
            rowBuilder: (row, column) => row,
            pageSize: 5,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('A1'), findsOneWidget);
      expect(find.text('A6'), findsNothing);
      expect(find.text('1-5 of 7'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('acui-pagination-next')));
      await tester.pumpAndSettle();
      expect(find.text('A6'), findsOneWidget);
      expect(find.text('6-7 of 7'), findsOneWidget);
    });

    testWidgets('data table pagination wraps on narrow widths', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          ACUIDataTable<String>(
            rows: const ['A1', 'A2', 'A3', 'A4', 'A5', 'A6'],
            columns: const [ACUITableColumn(key: 'name', label: 'Name')],
            rowBuilder: (row, column) => row,
            pageSize: 5,
          ),
          size: const Size(320, 700),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('1-5 of 6'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('acui-pagination-next')),
        findsOneWidget,
      );
    });

    testWidgets('table renders headers and handles row tap', (tester) async {
      String? tapped;
      await tester.pumpWidget(
        wrapApp(
          ACUITable<String>(
            rows: const ['Row one', 'Row two'],
            columns: const [ACUITableColumn(key: 'name', label: 'Name')],
            rowBuilder: (row, column) => row,
            onRowTap: (row) => tapped = row,
          ),
        ),
      );
      expect(find.text('Name'), findsOneWidget);
      await tester.tap(find.text('Row two'));
      await tester.pumpAndSettle();
      expect(tapped, 'Row two');
    });

    testWidgets('toast renders message and auto-dismisses', (tester) async {
      var dismissed = false;
      await tester.pumpWidget(
        wrapApp(
          Center(
            child: ACUIToast(
              message: 'Island saved',
              type: ACUIToastType.success,
              duration: const Duration(milliseconds: 50),
              onDismiss: () => dismissed = true,
            ),
          ),
        ),
      );
      expect(find.text('Island saved'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();
      expect(dismissed, isTrue);
    });

    testWidgets('loading spinner styles render', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          const Center(child: ACUILoadingSpinner(style: ACUILoadingStyle.dots)),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ACUILoadingSpinner), findsOneWidget);
    });
  });
}
