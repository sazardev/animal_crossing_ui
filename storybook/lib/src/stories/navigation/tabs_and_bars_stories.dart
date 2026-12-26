import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

const _tabLabels = ['Overview', 'Items', 'Villagers', 'Museum', 'Map'];
const _tabIcons = [
  StoryIcons.home,
  StoryIcons.favorite,
  StoryIcons.star,
  StoryIcons.search,
  StoryIcons.schedule,
];

WidgetbookComponent buildTabBarStories() {
  return WidgetbookComponent(
    name: 'ACUITabBar',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final activeShadow = context.knobs.boolean(
            label: 'Active shadow',
            initialValue: true,
          );
          final showContainer = context.knobs.boolean(
            label: 'Show container',
            initialValue: true,
          );
          final showIcons = context.knobs.boolean(
            label: 'Show icons',
            initialValue: false,
          );
          final tabCount = context.knobs.int.slider(
            label: 'Tabs',
            initialValue: 3,
            min: 2,
            max: 5,
          );
          return StoryCanvas(
            maxWidth: 720,
            child: _TabsPlayground(
              activeShadow: activeShadow,
              showContainer: showContainer,
              showIcons: showIcons,
              tabCount: tabCount,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            maxWidth: 720,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const StorySection(
                  label: 'WITH ICONS',
                  child: ACUITabBar(
                    tabs: ['Journal', 'Island', 'Museum', 'Map'],
                    currentIndex: 1,
                    onTabSelected: _noopIndex,
                    icons: [
                      ACUIIcon(StoryIcons.edit, size: 16),
                      ACUIIcon(StoryIcons.home, size: 16),
                      ACUIIcon(StoryIcons.star, size: 16),
                      ACUIIcon(StoryIcons.search, size: 16),
                    ],
                  ),
                ),
                StorySection(
                  label: 'NO CONTAINER · NO SHADOW',
                  child: ACUITabBar(
                    tabs: const ['Overview', 'Items', 'Villagers'],
                    currentIndex: 2,
                    onTabSelected: _noopIndex,
                    showContainer: false,
                    activeShadow: false,
                  ),
                ),
                StorySection(
                  label: 'CUSTOM COLORS',
                  child: ACUITabBar(
                    tabs: const ['Spring', 'Summer', 'Autumn'],
                    currentIndex: 0,
                    onTabSelected: _noopIndex,
                    backgroundColor: theme.secondaryBackgroundColor,
                    selectedColor: theme.successColor,
                    unselectedColor: theme.textMutedColor,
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

void _noopIndex(int index) {}

class _TabsPlayground extends StatefulWidget {
  const _TabsPlayground({
    required this.activeShadow,
    required this.showContainer,
    required this.showIcons,
    required this.tabCount,
  });

  final bool activeShadow;
  final bool showContainer;
  final bool showIcons;
  final int tabCount;

  @override
  State<_TabsPlayground> createState() => _TabsPlaygroundState();
}

class _TabsPlaygroundState extends State<_TabsPlayground> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final count = widget.tabCount.clamp(2, _tabLabels.length);
    final tabs = _tabLabels.take(count).toList();
    final index = _index.clamp(0, count - 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUITabBar(
          tabs: tabs,
          currentIndex: index,
          onTabSelected: (value) => setState(() => _index = value),
          icons: widget.showIcons
              ? [
                  for (var i = 0; i < count; i++)
                    ACUIIcon(
                      _tabIcons[i],
                      size: 16,
                      color: i == index
                          ? (theme.primaryColor == ACUIColors.primary
                                ? ACUIReferenceColors.tabActiveText
                                : theme.textColor)
                          : theme.textColor,
                    ),
                ]
              : null,
          activeShadow: widget.activeShadow,
          showContainer: widget.showContainer,
        ),
        const SizedBox(height: 16),
        ACUITabView(
          currentIndex: index,
          children: [
            for (final tab in tabs)
              ACUICard(child: Text('Showing $tab content')),
          ],
        ),
        const SizedBox(height: 12),
        StoryCaption('Selected tab: ${tabs[index]} · $count tabs'),
      ],
    );
  }
}

WidgetbookComponent buildTabViewStories() {
  return WidgetbookComponent(
    name: 'ACUITabView',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return StoryCanvas(maxWidth: 560, child: const _TabViewPlayground());
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return const StoryCanvas(
            maxWidth: 560,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'SECOND PANEL',
                  child: ACUITabView(
                    currentIndex: 1,
                    children: [
                      ACUICard(child: Text('First panel')),
                      ACUICard(child: Text('Second panel')),
                      ACUICard(child: Text('Third panel')),
                    ],
                  ),
                ),
                StorySection(
                  label: 'OUT-OF-RANGE INDEX IS CLAMPED',
                  child: ACUITabView(
                    currentIndex: 99,
                    children: [ACUICard(child: Text('Only panel'))],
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

class _TabViewPlayground extends StatefulWidget {
  const _TabViewPlayground();

  @override
  State<_TabViewPlayground> createState() => _TabViewPlaygroundState();
}

class _TabViewPlaygroundState extends State<_TabViewPlayground> {
  static const _tabs = ['Journal', 'Island', 'Map'];
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUITabBar(
          tabs: _tabs,
          currentIndex: _index,
          onTabSelected: (value) => setState(() => _index = value),
        ),
        const SizedBox(height: 16),
        ACUITabView(
          currentIndex: _index,
          children: const [
            ACUICard(child: Text('Journal entries and island notes.')),
            ACUICard(child: Text('Island layout and resident summary.')),
            ACUICard(child: Text('Map markers and favorite spots.')),
          ],
        ),
        const SizedBox(height: 12),
        StoryCaption('Current panel: ${_tabs[_index]}'),
      ],
    );
  }
}

WidgetbookComponent buildAppBarStories() {
  return WidgetbookComponent(
    name: 'ACUIAppBar',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island Guide',
          );
          final centerTitle = context.knobs.boolean(
            label: 'Center title',
            initialValue: false,
          );
          final showLeading = context.knobs.boolean(
            label: 'Show leading',
            initialValue: true,
          );
          final showActions = context.knobs.boolean(
            label: 'Show actions',
            initialValue: true,
          );
          final tinted = context.knobs.boolean(
            label: 'Tinted background',
            initialValue: false,
          );
          final height = context.knobs.double.slider(
            label: 'Height',
            initialValue: 56,
            min: 48,
            max: 80,
            divisions: 8,
            precision: 0,
          );
          return StoryCanvas(
            maxWidth: 720,
            child: ACUIAppBar(
              title: Text(title.isEmpty ? 'Title' : title),
              centerTitle: centerTitle,
              height: height,
              backgroundColor: tinted ? theme.secondaryBackgroundColor : null,
              leading: showLeading
                  ? const ACUIAvatar(child: Text('I'), radius: 16)
                  : null,
              actions: showActions
                  ? const [
                      ACUIBadge(
                        label: '2',
                        standalone: true,
                        islandColor: ACUIIslandColor.appRed,
                      ),
                      ACUIAvatar(child: Text('A'), radius: 16),
                    ]
                  : const [],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            maxWidth: 720,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const StorySection(
                  label: 'DEFAULT',
                  child: ACUIAppBar(
                    leading: ACUIAvatar(child: Text('I'), radius: 16),
                    title: Text('Island Guide'),
                    actions: [
                      ACUIBadge(label: '2', standalone: true),
                      ACUIAvatar(child: Text('A'), radius: 16),
                    ],
                  ),
                ),
                const StorySection(
                  label: 'CENTERED',
                  child: ACUIAppBar(
                    title: Text('Resident Services'),
                    centerTitle: true,
                    leading: ACUIAvatar(child: Text('T'), radius: 16),
                  ),
                ),
                StorySection(
                  label: 'TINTED · COMPACT',
                  child: ACUIAppBar(
                    title: const Text('Settings'),
                    height: 48,
                    backgroundColor: theme.primaryBackgroundColor,
                    actions: const [
                      ACUIIcon(
                        StoryIcons.settings,
                        size: 20,
                        color: ACUIReferenceColors.white,
                      ),
                    ],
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

WidgetbookComponent buildBottomNavigationStories() {
  return WidgetbookComponent(
    name: 'ACUIBottomNavigationBar',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final itemCount = context.knobs.int.slider(
            label: 'Items',
            initialValue: 4,
            min: 2,
            max: 5,
          );
          final height = context.knobs.double.slider(
            label: 'Height',
            initialValue: 68,
            min: 56,
            max: 84,
            divisions: 7,
            precision: 0,
          );
          final tinted = context.knobs.boolean(
            label: 'Tinted background',
            initialValue: false,
          );
          return StoryCanvas(
            maxWidth: 560,
            child: _BottomNavPlayground(
              itemCount: itemCount,
              height: height,
              tinted: tinted,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            maxWidth: 560,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const StorySection(
                  label: 'FOUR TABS',
                  child: ACUIBottomNavigationBar(
                    items: [
                      ACUIBottomNavigationBarItem(label: 'Home'),
                      ACUIBottomNavigationBarItem(label: 'Design'),
                      ACUIBottomNavigationBarItem(label: 'Catalog'),
                      ACUIBottomNavigationBarItem(label: 'Settings'),
                    ],
                    currentIndex: 0,
                    onTap: _noopIndex,
                  ),
                ),
                StorySection(
                  label: 'CUSTOM COLORS',
                  child: ACUIBottomNavigationBar(
                    height: 76,
                    backgroundColor: theme.contentColor,
                    selectedColor: theme.successColor,
                    unselectedColor: theme.textMutedColor,
                    items: const [
                      ACUIBottomNavigationBarItem(label: 'Home'),
                      ACUIBottomNavigationBarItem(label: 'Map'),
                      ACUIBottomNavigationBarItem(label: 'Profile'),
                    ],
                    currentIndex: 1,
                    onTap: _noopIndex,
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

class _BottomNavPlayground extends StatefulWidget {
  const _BottomNavPlayground({
    required this.itemCount,
    required this.height,
    required this.tinted,
  });

  final int itemCount;
  final double height;
  final bool tinted;

  @override
  State<_BottomNavPlayground> createState() => _BottomNavPlaygroundState();
}

class _BottomNavPlaygroundState extends State<_BottomNavPlayground> {
  static const _labels = ['Home', 'Design', 'Catalog', 'Settings', 'Profile'];
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final count = widget.itemCount.clamp(2, _labels.length);
    final labels = _labels.take(count).toList();
    final index = _index.clamp(0, count - 1);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIBottomNavigationBar(
          height: widget.height,
          backgroundColor: widget.tinted ? theme.contentColor : null,
          items: [
            for (final label in labels)
              ACUIBottomNavigationBarItem(label: label),
          ],
          currentIndex: index,
          onTap: (value) => setState(() => _index = value),
        ),
        const SizedBox(height: 16),
        ACUICard(child: Text('Page: ${labels[index]}')),
      ],
    );
  }
}
