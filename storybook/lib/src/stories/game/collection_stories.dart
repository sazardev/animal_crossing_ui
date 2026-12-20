import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildNookPhoneStories() {
  return WidgetbookComponent(
    name: 'ACUINookPhone',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final columns = context.knobs.int.slider(
            label: 'Columns',
            initialValue: 3,
            min: 2,
            max: 4,
          );
          final showBadges = context.knobs.boolean(
            label: 'Show badges',
            initialValue: true,
          );
          final appCount = context.knobs.int.slider(
            label: 'Apps',
            initialValue: 6,
            min: 0,
            max: 8,
          );
          return StoryCanvas(
            child: _NookPhonePlayground(
              columns: columns,
              showBadges: showBadges,
              appCount: appCount,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final apps = _nookApps(showBadges: true);
          return StoryCanvas(
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: [
                ACUINookPhone(
                  apps: apps.take(6).toList(),
                  columns: 3,
                  onAppTap: (_) {},
                ),
                const SizedBox(
                  width: 320,
                  child: ACUINookPhone(apps: [], columns: 4),
                ),
                ACUINookPhone(apps: apps, columns: 4, onAppTap: (_) {}),
              ],
            ),
          );
        },
      ),
    ],
  );
}

List<ACUINookPhoneApp> _nookApps({required bool showBadges}) {
  const data = [
    ('map', 'Map', 'M', 0),
    ('diary', 'Diary', 'D', 2),
    ('camera', 'Camera', 'C', 0),
    ('shopping', 'Shop', 'S', 1),
    ('design', 'Design', 'P', 0),
    ('settings', 'Settings', 'O', 0),
    ('critters', 'Critters', 'B', 4),
    ('passport', 'Passport', 'P', 0),
  ];
  return [
    for (final entry in data)
      ACUINookPhoneApp(
        id: entry.$1,
        name: entry.$2,
        icon: entry.$3,
        badge: showBadges && entry.$4 > 0 ? entry.$4 : null,
      ),
  ];
}

class _NookPhonePlayground extends StatefulWidget {
  const _NookPhonePlayground({
    required this.columns,
    required this.showBadges,
    required this.appCount,
  });

  final int columns;
  final bool showBadges;
  final int appCount;

  @override
  State<_NookPhonePlayground> createState() => _NookPhonePlaygroundState();
}

class _NookPhonePlaygroundState extends State<_NookPhonePlayground> {
  String _lastApp = 'None';

  @override
  Widget build(BuildContext context) {
    final apps = _nookApps(
      showBadges: widget.showBadges,
    ).take(widget.appCount).toList();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUINookPhone(
          apps: apps,
          columns: widget.columns,
          onAppTap: (app) => setState(() => _lastApp = app.name),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          '${apps.length} apps · ${widget.columns} columns · '
          'last opened: $_lastApp',
        ),
      ],
    );
  }
}

WidgetbookComponent buildProgressTrackerStories() {
  return WidgetbookComponent(
    name: 'ACUIProgressTracker',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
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
          final icon = context.knobs.string(
            label: 'Icon glyph',
            initialValue: 'M',
          );
          final showPercentage = context.knobs.boolean(
            label: 'Show percentage',
            initialValue: true,
          );
          final tone = context.knobs.object.dropdown<String>(
            label: 'Fill tone',
            options: const ['Theme', 'Primary', 'Success', 'Warning', 'Error'],
            initialOption: 'Theme',
          );
          final color = switch (tone) {
            'Primary' => theme.primaryColor,
            'Success' => theme.successColor,
            'Warning' => theme.warningColor,
            'Error' => theme.errorColor,
            _ => null,
          };
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: ACUIProgressTracker(
                title: title.isEmpty ? 'Collection' : title,
                current: current,
                total: total,
                icon: icon.isEmpty ? null : icon,
                showPercentage: showPercentage,
                color: color,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  StorySection(
                    label: 'START · EMPTY',
                    child: ACUIProgressTracker(
                      title: 'Fossil collection',
                      current: 0,
                      total: 60,
                    ),
                  ),
                  StorySection(
                    label: 'IN PROGRESS',
                    child: ACUIProgressTracker(
                      title: 'Museum collection',
                      current: 42,
                      total: 60,
                      icon: 'M',
                    ),
                  ),
                  StorySection(
                    label: 'COMPLETE',
                    child: ACUIProgressTracker(
                      title: 'Island rating',
                      current: 100,
                      total: 100,
                      showPercentage: false,
                    ),
                  ),
                  StorySection(
                    label: 'EDGE CASES · CLAMPED & ZERO TOTAL',
                    child: ACUIProgressTracker(
                      title: 'Overflow & empty',
                      current: 9,
                      total: 5,
                    ),
                  ),
                  StorySection(
                    label: 'ZERO TOTAL',
                    child: ACUIProgressTracker(
                      title: 'No goal set',
                      current: 0,
                      total: 0,
                    ),
                  ),
                ],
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
              child: _AchievementPlayground(
                title: title,
                description: description,
                tier: tier,
                unlocked: unlocked,
                progress: progress,
                maxProgress: maxProgress,
                reward: reward,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                for (final tier in AchievementTier.values)
                  SizedBox(
                    width: 300,
                    child: ACUIAchievementBadge(
                      title: '${tier.name} milestone',
                      description: 'Reach ${tier.index + 1} island milestone.',
                      tier: tier,
                      isUnlocked: true,
                      progress: tier.index + 1,
                      maxProgress: 4,
                      reward: 100 * (tier.index + 1),
                      onTap: () {},
                    ),
                  ),
                const SizedBox(
                  width: 300,
                  child: ACUIAchievementBadge(
                    title: 'Locked Platinum',
                    description: 'Complete every museum donation.',
                    tier: AchievementTier.platinum,
                    progress: 2,
                    maxProgress: 5,
                    reward: 500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _AchievementPlayground extends StatefulWidget {
  const _AchievementPlayground({
    required this.title,
    required this.description,
    required this.tier,
    required this.unlocked,
    required this.progress,
    required this.maxProgress,
    required this.reward,
  });

  final String title;
  final String description;
  final AchievementTier tier;
  final bool unlocked;
  final int progress;
  final int maxProgress;
  final int reward;

  @override
  State<_AchievementPlayground> createState() => _AchievementPlaygroundState();
}

class _AchievementPlaygroundState extends State<_AchievementPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIAchievementBadge(
          title: widget.title.isEmpty ? 'Achievement' : widget.title,
          description: widget.description.isEmpty
              ? 'Achievement description'
              : widget.description,
          tier: widget.tier,
          isUnlocked: widget.unlocked,
          progress: widget.progress,
          maxProgress: widget.maxProgress,
          reward: widget.reward == 0 ? null : widget.reward,
          onTap: () => setState(() => _taps++),
        ),
        const SizedBox(height: 12),
        StoryCaption('Achievement taps: $_taps'),
      ],
    );
  }
}

const _inventoryItems = <ACUIInventoryItem?>[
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

WidgetbookComponent buildInventoryGridStories() {
  return WidgetbookComponent(
    name: 'ACUIInventoryGrid',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final columns = context.knobs.int.slider(
            label: 'Columns',
            initialValue: 5,
            min: 3,
            max: 6,
          );
          final handleLongPress = context.knobs.boolean(
            label: 'Long press handler',
            initialValue: true,
          );
          return StoryCanvas(
            child: _InventoryPlayground(
              columns: columns,
              handleLongPress: handleLongPress,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'EMPTY POCKETS',
                  child: ACUIInventoryGrid(
                    items: [null, null, null, null, null],
                    columns: 5,
                  ),
                ),
                StorySection(
                  label: 'PARTIAL POCKET · SELECTED',
                  child: ACUIInventoryGrid(
                    items: [null, null, null],
                    columns: 5,
                    selectedIndex: 2,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _InventoryPlayground extends StatefulWidget {
  const _InventoryPlayground({
    required this.columns,
    required this.handleLongPress,
  });

  final int columns;
  final bool handleLongPress;

  @override
  State<_InventoryPlayground> createState() => _InventoryPlaygroundState();
}

class _InventoryPlaygroundState extends State<_InventoryPlayground> {
  int _selected = 0;
  int? _longPressed;

  @override
  Widget build(BuildContext context) {
    final selected = _inventoryItems[_selected];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIInventoryGrid(
          items: _inventoryItems,
          columns: widget.columns,
          selectedIndex: _selected,
          onItemTap: (index) => setState(() => _selected = index),
          onItemLongPress: widget.handleLongPress
              ? (index) => setState(() => _longPressed = index)
              : null,
        ),
        const SizedBox(height: 16),
        StoryCaption(
          selected == null
              ? 'Empty pocket selected'
              : 'Selected: ${selected.name} · long press: '
                    '${_longPressed == null ? '—' : '#${_longPressed! + 1}'}',
        ),
      ],
    );
  }
}

WidgetbookComponent buildReactionWheelStories() {
  const palette = [
    ('joy', 'J', 'Joy'),
    ('shock', 'S', 'Shock'),
    ('wave', 'W', 'Wave'),
    ('heart', 'H', 'Love'),
    ('clap', 'C', 'Clap'),
    ('laugh', 'L', 'Laugh'),
    ('sing', 'M', 'Sing'),
    ('sleep', 'Z', 'Sleep'),
  ];

  return WidgetbookComponent(
    name: 'ACUIReactionWheel',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final count = context.knobs.int.slider(
            label: 'Reactions',
            initialValue: 6,
            min: 3,
            max: 8,
          );
          final size = context.knobs.double.slider(
            label: 'Size',
            initialValue: 280,
            min: 200,
            max: 300,
            divisions: 10,
            precision: 0,
          );
          final centerSize = context.knobs.double.slider(
            label: 'Center size',
            initialValue: 80,
            min: 56,
            max: 100,
            divisions: 11,
            precision: 0,
          );
          return StoryCanvas(
            child: _ReactionWheelPlayground(
              reactions: [
                for (final item in palette.take(count))
                  ACUIReaction(id: item.$1, emoji: item.$2, label: item.$3),
              ],
              size: size,
              centerSize: centerSize,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ACUIReactionWheel(
                  size: 220,
                  centerSize: 64,
                  reactions: const [
                    ACUIReaction(id: 'joy', emoji: 'J', label: 'Joy'),
                    ACUIReaction(id: 'shock', emoji: 'S', label: 'Shock'),
                    ACUIReaction(id: 'wave', emoji: 'W', label: 'Wave'),
                    ACUIReaction(id: 'heart', emoji: 'H', label: 'Love'),
                  ],
                  onReactionSelected: (_) {},
                ),
                ACUIReactionWheel(
                  size: 280,
                  centerSize: 80,
                  reactions: [
                    for (final item in palette)
                      ACUIReaction(id: item.$1, emoji: item.$2, label: item.$3),
                  ],
                  onReactionSelected: (_) {},
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _ReactionWheelPlayground extends StatefulWidget {
  const _ReactionWheelPlayground({
    required this.reactions,
    required this.size,
    required this.centerSize,
  });

  final List<ACUIReaction> reactions;
  final double size;
  final double centerSize;

  @override
  State<_ReactionWheelPlayground> createState() =>
      _ReactionWheelPlaygroundState();
}

class _ReactionWheelPlaygroundState extends State<_ReactionWheelPlayground> {
  String _selected = 'None';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIReactionWheel(
          key: ValueKey(widget.reactions.length),
          reactions: widget.reactions,
          size: widget.size,
          centerSize: widget.centerSize,
          onReactionSelected: (reaction) =>
              setState(() => _selected = reaction.label ?? reaction.id),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          'Hover a reaction to preview its label · last selected: $_selected',
        ),
      ],
    );
  }
}
