import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildNookPhoneStories() {
  return WidgetbookComponent(
    name: 'ACUINookPhone',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: ACUINookPhone(
              columns: 3,
              apps: const [
                ACUINookPhoneApp(id: 'map', name: 'Map', icon: 'M'),
                ACUINookPhoneApp(
                  id: 'diary',
                  name: 'Diary',
                  icon: 'D',
                  badge: 2,
                ),
                ACUINookPhoneApp(id: 'camera', name: 'Camera', icon: 'C'),
                ACUINookPhoneApp(
                  id: 'shopping',
                  name: 'Shop',
                  icon: 'S',
                  badge: 1,
                ),
                ACUINookPhoneApp(id: 'design', name: 'Design', icon: 'P'),
                ACUINookPhoneApp(id: 'settings', name: 'Settings', icon: 'O'),
              ],
              onAppTap: (_) {},
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildProgressTrackerStories() {
  return WidgetbookComponent(
    name: 'ACUIProgressTracker',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Museum collection',
          );
          final current = context.knobs.int.slider(
            label: 'Current',
            initialValue: 42,
            min: 0,
            max: 60,
          );
          final total = context.knobs.int.slider(
            label: 'Total',
            initialValue: 60,
            min: 1,
            max: 100,
          );
          final showPercentage = context.knobs.boolean(
            label: 'Show percentage',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: ACUIProgressTracker(
                title: title.isEmpty ? 'Collection' : title,
                current: current,
                total: total,
                showPercentage: showPercentage,
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildAchievementBadgeStories() {
  return WidgetbookComponent(
    name: 'ACUIAchievementBadge',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Bell Saver',
          );
          final description = context.knobs.string(
            label: 'Description',
            initialValue: 'Save 10,000 Bells in your account.',
          );
          final tier = context.knobs.object.dropdown<AchievementTier>(
            label: 'Tier',
            options: AchievementTier.values,
            initialOption: AchievementTier.gold,
          );
          final unlocked = context.knobs.boolean(
            label: 'Unlocked',
            initialValue: true,
          );
          final progress = context.knobs.int.slider(
            label: 'Progress',
            initialValue: 3,
            min: 0,
            max: 5,
          );
          final maxProgress = context.knobs.int.slider(
            label: 'Max progress',
            initialValue: 5,
            min: 1,
            max: 10,
          );
          final reward = context.knobs.int.slider(
            label: 'Reward',
            initialValue: 300,
            min: 0,
            max: 1000,
            divisions: 10,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ACUIAchievementBadge(
                title: title.isEmpty ? 'Achievement' : title,
                description: description.isEmpty
                    ? 'Achievement description'
                    : description,
                tier: tier,
                isUnlocked: unlocked,
                progress: progress,
                maxProgress: maxProgress,
                reward: reward == 0 ? null : reward,
                onTap: () {},
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildInventoryGridStories() {
  return WidgetbookComponent(
    name: 'ACUIInventoryGrid',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return const StoryCanvas(child: _InventoryPlayground());
        },
      ),
    ],
  );
}

class _InventoryPlayground extends StatefulWidget {
  const _InventoryPlayground();

  @override
  State<_InventoryPlayground> createState() => _InventoryPlaygroundState();
}

class _InventoryPlaygroundState extends State<_InventoryPlayground> {
  static const _items = <ACUIInventoryItem?>[
    ACUIInventoryItem(id: 'apple', name: 'Apple', quantity: 3),
    ACUIInventoryItem(id: 'pear', name: 'Pear', quantity: 2),
    ACUIInventoryItem(id: 'peach', name: 'Peach'),
    ACUIInventoryItem(id: 'cherry', name: 'Cherry'),
    ACUIInventoryItem(id: 'orange', name: 'Orange'),
    ACUIInventoryItem(id: 'shell', name: 'Shell', quantity: 5),
    ACUIInventoryItem(id: 'fossil', name: 'Fossil'),
    null,
    null,
    null,
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIInventoryGrid(
          items: _items,
          columns: 5,
          selectedIndex: _selected,
          onItemTap: (index) => setState(() => _selected = index),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _items[_selected] == null
              ? 'Empty pocket selected'
              : 'Selected: ${_items[_selected]!.name}',
        ),
      ],
    );
  }
}

WidgetbookComponent buildReactionWheelStories() {
  return WidgetbookComponent(
    name: 'ACUIReactionWheel',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIReactionWheel(
                  size: 280,
                  centerSize: 80,
                  reactions: const [
                    ACUIReaction(id: 'joy', emoji: 'J', label: 'Joy'),
                    ACUIReaction(id: 'shock', emoji: 'S', label: 'Shock'),
                    ACUIReaction(id: 'wave', emoji: 'W', label: 'Wave'),
                    ACUIReaction(id: 'heart', emoji: 'H', label: 'Love'),
                    ACUIReaction(id: 'clap', emoji: 'C', label: 'Clap'),
                    ACUIReaction(id: 'laugh', emoji: 'L', label: 'Laugh'),
                  ],
                  onReactionSelected: (_) {},
                ),
                const SizedBox(height: 16),
                const StoryCaption('Hover a reaction to preview its label.'),
              ],
            ),
          );
        },
      ),
    ],
  );
}
