import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_helpers.dart';

void main() {
  testWidgets('bell and fruit counters format and expose controls', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var count = 3;
    await tester.pumpWidget(
      wrapApp(
        StatefulBuilder(
          builder: (context, setState) => Column(
            children: [
              const ACUIBellCounter(amount: 10803, animated: false),
              ACUIFruitCounter(
                fruitType: FruitType.apple,
                count: count,
                onIncrement: () => setState(() => count++),
                onDecrement: () => setState(() => count--),
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('10,803'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(ACUIBellCounter)),
      isSemantics(label: '10,803 Bells'),
    );
    expect(
      tester.getSemantics(
        find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == 'Apple: 3',
        ),
      ),
      isSemantics(label: 'Apple: 3'),
    );
    await tester.ensureVisible(find.bySemanticsLabel('Increase Apple count'));
    await tester.tap(find.bySemanticsLabel('Increase Apple count'));
    await tester.pump();
    expect(count, 4);
    await tester.ensureVisible(find.bySemanticsLabel('Decrease Apple count'));
    await tester.tap(find.bySemanticsLabel('Decrease Apple count'));
    await tester.pump();
    expect(count, 3);
    semantics.dispose();
  });

  testWidgets('weather and seasonal banners paint motifs and are labelled', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      wrapApp(
        const Column(
          children: [
            ACUIWeatherWidget(
              condition: WeatherCondition.sunny,
              temperature: 24,
              location: 'Island',
            ),
            ACUISeasonalBanner(season: Season.autumn, message: 'Leaves!'),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(ACUIWeatherWidget)),
      isSemantics(label: 'Sunny, 24 degrees Celsius, Island'),
    );
    expect(
      tester.getSemantics(find.byType(ACUISeasonalBanner)),
      isSemantics(label: 'Autumn. Leaves!'),
    );
    final texts = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .join(' ');
    expect(texts.contains('☀'), isFalse);
    expect(texts.contains('🍂'), isFalse);
    expect(find.byType(CustomPaint), findsWidgets);
    semantics.dispose();
  });

  testWidgets('achievement, villager and catalog cards expose labels and taps', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var achievementTap = false;
    var villagerTap = false;
    var catalogTap = false;
    await tester.pumpWidget(
      wrapApp(
        SingleChildScrollView(
          child: Column(
            children: [
              ACUIAchievementBadge(
                title: 'Bell Saver',
                description: 'Save 10,000 bells',
                tier: AchievementTier.gold,
                isUnlocked: true,
                progress: 3,
                maxProgress: 5,
                reward: 300,
                onTap: () => achievementTap = true,
              ),
              ACUIVillagerCard(
                name: 'Isabelle',
                personality: VillagerPersonality.normal,
                species: 'Dog',
                catchphrase: 'Oh my!',
                isFavorite: true,
                onTap: () => villagerTap = true,
              ),
              ACUICatalogCard(
                name: 'Wooden Chair',
                price: 1200,
                category: 'Furniture',
                isOwned: true,
                onTap: () => catalogTap = true,
              ),
            ],
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.text('Bell Saver')),
      isSemantics(
        label:
            'Bell Saver. Save 10,000 bells. Gold tier. 3 of 5 progress. 300 reward. Unlocked',
      ),
    );
    await tester.tap(find.text('Bell Saver'));
    await tester.tap(find.text('Isabelle'));
    await tester.tap(find.text('Wooden Chair'));
    await tester.pump();
    expect(achievementTap, isTrue);
    expect(villagerTap, isTrue);
    expect(catalogTap, isTrue);
    final texts = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .join(' ');
    expect(texts.contains('🏆'), isFalse);
    expect(texts.contains('🦝'), isFalse);
    expect(texts.contains('✓'), isFalse);
    expect(find.text('Gold'), findsOneWidget);
    expect(find.text('Reward '), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('fossil, bottle, tracker, phone, wheel and inventory interact', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var fossilTap = false;
    var bottleOpen = false;
    var opened = false;
    var appTap = '';
    ACUIReaction? reaction;
    var slotTap = -1;
    await tester.pumpWidget(
      wrapApp(
        SingleChildScrollView(
          child: Column(
            children: [
              ACUIFossilDisplay(
                name: 'T-Rex Skull',
                isDonated: true,
                onTap: () => fossilTap = true,
              ),
              StatefulBuilder(
                builder: (context, setBottleState) => ACUIMessageBottle(
                  message: 'Hello from afar',
                  author: 'Mystery',
                  isOpened: opened,
                  onOpen: () {
                    bottleOpen = true;
                    setBottleState(() => opened = true);
                  },
                ),
              ),
              const ACUIProgressTracker(
                title: 'Museum',
                current: 42,
                total: 60,
              ),
              ACUINookPhone(
                apps: const [
                  ACUINookPhoneApp(
                    id: 'map',
                    name: 'Map',
                    icon: 'M',
                    badge: 2,
                  ),
                ],
                onAppTap: (app) => appTap = app.id,
              ),
              ACUIReactionWheel(
                reactions: const [
                  ACUIReaction(id: 'joy', emoji: 'J', label: 'Joy'),
                ],
                size: 200,
                centerSize: 60,
                onReactionSelected: (value) => reaction = value,
              ),
              ACUIInventoryGrid(
                items: const [
                  ACUIInventoryItem(id: '1', name: 'Apple', quantity: 2),
                ],
                columns: 1,
                onItemTap: (index) => slotTap = index,
              ),
            ],
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.text('T-Rex Skull')),
      isSemantics(label: 'T-Rex Skull. Donated'),
    );
    await tester.tap(find.text('T-Rex Skull'));
    await tester.tap(find.text('Tap to open'));
    await tester.pumpAndSettle();
    expect(fossilTap, isTrue);
    expect(bottleOpen, isTrue);
    expect(find.text('Hello from afar'), findsOneWidget);
    expect(
      tester.getSemantics(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              w.properties.label == 'Museum. 42 of 60, 70 percent',
        ),
      ),
      isSemantics(label: 'Museum. 42 of 60, 70 percent'),
    );
    await tester.ensureVisible(find.text('Map'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Map'));
    await tester.pump();
    expect(appTap, 'map');
    expect(
      tester.getSemantics(find.text('Map')),
      isSemantics(label: 'Map, 2 notifications', isButton: true),
    );
    await tester.ensureVisible(find.text('J'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('J'));
    await tester.pump();
    expect(reaction?.id, 'joy');
    final slot = find.descendant(
      of: find.byType(ACUIInventoryGrid),
      matching: find.byType(GestureDetector),
    );
    await tester.ensureVisible(slot.first);
    await tester.pumpAndSettle();
    await tester.tap(slot.first);
    await tester.pump();
    expect(slotTap, 0);
    expect(
      tester.getSemantics(slot.first),
      isSemantics(label: 'Apple, quantity 2'),
    );
    final texts = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .join(' ');
    expect(texts.contains('📶'), isFalse);
    expect(texts.contains('🔋'), isFalse);
    expect(texts.contains('😊'), isFalse);
    semantics.dispose();
  });
}
