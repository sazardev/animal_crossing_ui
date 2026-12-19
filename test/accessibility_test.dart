import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_helpers.dart';

void main() {
  testWidgets('button exposes accessible button semantics and focus', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpWidget(
      wrapApp(
        Center(
          child: ACUIButton(
            onPressed: () => taps++,
            child: const Text('Save island'),
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUIButton)),
      isSemantics(
        label: 'Save island',
        isButton: true,
        isEnabled: true,
        isFocusable: true,
        hasTapAction: true,
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(taps, 1);
    semantics.dispose();
  });

  testWidgets('disabled button is exposed as disabled', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      wrapApp(
        const Center(
          child: ACUIButton(onPressed: null, child: Text('Locked')),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUIButton)),
      isSemantics(
        label: 'Locked',
        isButton: true,
        isEnabled: false,
        hasEnabledState: true,
      ),
    );
    semantics.dispose();
  });

  testWidgets('selection controls expose state and toggle by keyboard', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var switchValue = true;
    var checkValue = true;
    var radioValue = 'a';
    await tester.pumpWidget(
      wrapApp(
        StatefulBuilder(
          builder: (context, setState) => Column(
            children: [
              ACUISwitch(
                value: switchValue,
                semanticLabel: 'Lights',
                onChanged: (v) => setState(() => switchValue = v),
              ),
              ACUICheckbox(
                value: checkValue,
                label: const Text('Audio'),
                onChanged: (v) => setState(() => checkValue = v),
              ),
              ACUIRadio<String>(
                value: 'a',
                groupValue: radioValue,
                label: const Text('Option A'),
                onChanged: (v) => setState(() => radioValue = v!),
              ),
            ],
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUISwitch)),
      isSemantics(
        label: 'Lights',
        hasToggledState: true,
        isToggled: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUICheckbox)),
      isSemantics(
        label: 'Audio',
        hasCheckedState: true,
        isChecked: true,
        isEnabled: true,
        isInMutuallyExclusiveGroup: false,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUIRadio<String>)),
      isSemantics(
        label: 'Option A',
        hasCheckedState: true,
        isChecked: true,
        isEnabled: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
      ),
    );

    await tester.tap(find.byType(ACUISwitch));
    await tester.tap(find.text('Audio'));
    await tester.pumpAndSettle();
    expect(switchValue, isFalse);
    expect(checkValue, isFalse);

    // Switch is the first focusable control in traversal order.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(switchValue, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(checkValue, isTrue);
    semantics.dispose();
  });

  testWidgets('slider exposes range semantics and arrow keys adjust value', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var value = 0.5;
    await tester.pumpWidget(
      wrapApp(
        StatefulBuilder(
          builder: (context, setState) => SizedBox(
            width: 300,
            child: ACUISlider(
              value: value,
              semanticLabel: 'Volume',
              onChanged: (v) => setState(() => value = v),
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(
        find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == 'Volume',
        ),
      ),
      isSemantics(
        label: 'Volume',
        value: '50%',
        isSlider: true,
        isEnabled: true,
        hasIncreaseAction: true,
        hasDecreaseAction: true,
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(value, closeTo(0.55, 0.001));
    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    await tester.pump();
    expect(value, 0.0);
    semantics.dispose();
  });

  testWidgets('text field exposes hint, clear action and disabled state', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final controller = TextEditingController(text: 'Mango');
    await tester.pumpWidget(
      wrapApp(
        Column(
          children: [
            ACUITextField(
              controller: controller,
              placeholder: 'Island name',
              allowClear: true,
            ),
            const ACUITextField(placeholder: 'Disabled', enabled: false),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(EditableText).first),
      isSemantics(
        hint: 'Island name',
        isTextField: true,
        isEnabled: true,
        hasEnabledState: true,
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Clear text')),
      isSemantics(label: 'Clear text', isButton: true),
    );
    await tester.tap(find.bySemanticsLabel('Clear text'));
    await tester.pump();
    expect(controller.text, isEmpty);
    expect(
      tester.getSemantics(find.byType(EditableText).last),
      isSemantics(isTextField: true, isReadOnly: true),
    );
    semantics.dispose();
  });

  testWidgets('tabs, list tiles, bottom navigation and drawers expose state', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      wrapApp(
        Column(
          children: [
            ACUITabBar(
              tabs: const ['Overview', 'Journal'],
              currentIndex: 0,
              onTabSelected: (_) {},
            ),
            ACUIListTile(
              title: const Text('Tom Nook'),
              subtitle: const Text('Island representative'),
              selected: true,
              onTap: () {},
            ),
            ACUIBottomNavigationBar(
              currentIndex: 1,
              onTap: (_) {},
              items: const [
                ACUIBottomNavigationBarItem(label: 'Today'),
                ACUIBottomNavigationBarItem(label: 'Map'),
              ],
            ),
            ACUINavigationDrawerItem(
              label: 'Menu home',
              selected: true,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(
        find.descendant(
          of: find.byType(ACUITabBar),
          matching: find.text('Overview'),
        ),
      ),
      isSemantics(label: 'Overview', isButton: true, isSelected: true),
    );
    expect(
      tester.getSemantics(
        find.descendant(
          of: find.byType(ACUITabBar),
          matching: find.text('Journal'),
        ),
      ),
      isSemantics(label: 'Journal', isButton: true, isSelected: false),
    );
    expect(
      tester.getSemantics(find.text('Tom Nook')),
      isSemantics(
        label: 'Tom Nook\nIsland representative',
        isButton: true,
        isSelected: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(
        find.descendant(
          of: find.byType(ACUIBottomNavigationBar),
          matching: find.text('Map'),
        ),
      ),
      isSemantics(label: 'Map', isButton: true, isSelected: true),
    );
    expect(
      tester.getSemantics(find.text('Menu home')),
      isSemantics(label: 'Menu home', isButton: true, isSelected: true),
    );
    semantics.dispose();
  });

  testWidgets('expansion panel and dropdown expose expanded/button semantics', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      wrapApp(
        Column(
          children: [
            const ACUIExpansionPanel(
              title: 'How to fish?',
              content: Text('Use the rod!'),
            ),
            ACUIDropdown<String>(
              value: 'apple',
              items: const [
                ACUIDropdownItem(value: 'apple', child: Text('Apple')),
              ],
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );
    final panelHeader = find.text('How to fish?');
    expect(
      tester.getSemantics(panelHeader),
      isSemantics(
        label: 'How to fish?',
        isButton: true,
        hasExpandedState: true,
        isExpanded: false,
      ),
    );
    await tester.tap(find.text('How to fish?'));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(panelHeader),
      isSemantics(
        label: 'How to fish?',
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
      ),
    );
    expect(
      tester.getSemantics(find.text('Apple')),
      isSemantics(
        label: 'Apple',
        isButton: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });

  testWidgets('tooltip and live region snackbar announce content', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      wrapApp(
        const Column(
          children: [
            ACUITooltip(
              message: 'Island tip',
              child: SizedBox(width: 100, height: 40, child: Text('Trigger')),
            ),
            SizedBox(
              height: 120,
              child: Stack(
                children: [
                  ACUISnackbar(message: 'Item added to inventory'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUITooltip)),
      isSemantics(tooltip: 'Island tip'),
    );
    expect(
      tester.getSemantics(find.byType(ACUISnackbar)),
      isSemantics(
        label: 'Item added to inventory',
        isLiveRegion: true,
      ),
    );
    semantics.dispose();
  });

  testWidgets('dialog close and tag remove buttons have labels', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var closed = false;
    await tester.pumpWidget(
      wrapApp(
        Column(
          children: [
            ACUIDialog(
              title: const Text('Title'),
              content: const Text('Body'),
              onClose: () => closed = true,
            ),
            ACUITag(
              label: const Text('Removable'),
              onTap: () {},
              onClose: () {},
            ),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Close')),
      isSemantics(label: 'Close', isButton: true, hasTapAction: true),
    );
    await tester.tap(find.bySemanticsLabel('Close'));
    await tester.pump();
    expect(closed, isTrue);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Remove tag')),
      isSemantics(label: 'Remove tag', isButton: true),
    );
    semantics.dispose();
  });
}
