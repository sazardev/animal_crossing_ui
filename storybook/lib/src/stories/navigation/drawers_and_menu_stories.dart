import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

WidgetbookComponent buildDrawerStories() {
  return WidgetbookComponent(
    name: 'ACUIDrawer',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final width = context.knobs.double.slider(
            label: 'Width',
            initialValue: 280,
            min: 240,
            max: 340,
            divisions: 10,
            precision: 0,
          );
          final elevation = context.knobs.double.slider(
            label: 'Elevation',
            initialValue: 0,
            min: 0,
            max: 12,
            divisions: 6,
            precision: 0,
          );
          final showHeader = context.knobs.boolean(
            label: 'Show header',
            initialValue: true,
          );
          final showFooter = context.knobs.boolean(
            label: 'Show footer',
            initialValue: true,
          );
          return StoryCanvas(
            maxWidth: 720,
            child: _DrawerPlayground(
              width: width,
              elevation: elevation,
              showHeader: showHeader,
              showFooter: showFooter,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Modal',
        builder: (context) {
          return const StoryCanvas(child: _DrawerModalLauncher());
        },
      ),
    ],
  );
}

class _DrawerPlayground extends StatefulWidget {
  const _DrawerPlayground({
    required this.width,
    required this.elevation,
    required this.showHeader,
    required this.showFooter,
  });

  final double width;
  final double elevation;
  final bool showHeader;
  final bool showFooter;

  @override
  State<_DrawerPlayground> createState() => _DrawerPlaygroundState();
}

class _DrawerPlaygroundState extends State<_DrawerPlayground> {
  String _selected = 'Home';
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 440,
          child: Align(
            alignment: Alignment.topLeft,
            child: ACUIDrawer(
              width: widget.width,
              elevation: widget.elevation,
              header: widget.showHeader
                  ? const ACUIDrawerHeader(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Island Guide',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4),
                          StoryCaption('A cozy navigation drawer'),
                        ],
                      ),
                    )
                  : null,
              footer: widget.showFooter
                  ? const Padding(
                      padding: EdgeInsets.all(8),
                      child: StoryCaption('Island Guide · v1.0'),
                    )
                  : null,
              sections: [
                ACUIDrawerSection(
                  title: 'EXPLORE',
                  items: [
                    ACUIDrawerItem(
                      title: 'Home',
                      subtitle: 'Island overview',
                      isSelected: _selected == 'Home',
                      onTap: () => _select('Home'),
                    ),
                    ACUIDrawerItem(
                      title: 'Design',
                      subtitle: 'Colors, spacing and type',
                      isSelected: _selected == 'Design',
                      onTap: () => _select('Design'),
                    ),
                    const ACUIDrawerItem(
                      title: 'Catalog',
                      subtitle: 'Disabled item (no callback)',
                    ),
                  ],
                ),
                ACUIDrawerSection(
                  title: 'SETTINGS',
                  showDivider: false,
                  items: [
                    ACUIDrawerItem(
                      title: 'Preferences',
                      isSelected: _selected == 'Preferences',
                      trailing: const ACUIBadge(
                        label: '3',
                        size: ACUIBadgeSize.small,
                        standalone: true,
                      ),
                      onTap: () => _select('Preferences'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        StoryCaption('Selected: $_selected · taps: $_taps'),
      ],
    );
  }

  void _select(String title) {
    setState(() {
      _selected = title;
      _taps++;
    });
  }
}

class _DrawerModalLauncher extends StatefulWidget {
  const _DrawerModalLauncher();

  @override
  State<_DrawerModalLauncher> createState() => _DrawerModalLauncherState();
}

class _DrawerModalLauncherState extends State<_DrawerModalLauncher> {
  int _opened = 0;
  int _closed = 0;

  Future<void> _open() async {
    setState(() => _opened++);
    await showACUIDrawer(
      context: context,
      drawer: ACUIDrawer(
        header: const ACUIDrawerHeader(
          child: Text(
            'Island Guide',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),
        sections: [
          ACUIDrawerSection(
            title: 'EXPLORE',
            items: [
              ACUIDrawerItem(
                title: 'Home',
                subtitle: 'Island overview',
                isSelected: true,
                onTap: () => Navigator.of(context).pop(),
              ),
              ACUIDrawerItem(
                title: 'Design',
                subtitle: 'Colors, spacing and type',
                onTap: () => Navigator.of(context).pop(),
              ),
              ACUIDrawerItem(
                title: 'Catalog',
                subtitle: 'Component catalog',
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ],
      ),
    );
    if (!mounted) return;
    setState(() => _closed++);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(onPressed: _open, child: const Text('Open drawer')),
        const SizedBox(height: 16),
        StoryCaption(
          'Overlay opens: $_opened · closed: $_closed. '
          'Tap the scrim or an item to close.',
        ),
      ],
    );
  }
}

WidgetbookComponent buildNavigationDrawerStories() {
  return WidgetbookComponent(
    name: 'ACUINavigationDrawer',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final width = context.knobs.double.slider(
            label: 'Width',
            initialValue: 280,
            min: 240,
            max: 340,
            divisions: 10,
            precision: 0,
          );
          final showHeader = context.knobs.boolean(
            label: 'Show header',
            initialValue: true,
          );
          final showFooter = context.knobs.boolean(
            label: 'Show footer',
            initialValue: true,
          );
          final showIcons = context.knobs.boolean(
            label: 'Show icons',
            initialValue: true,
          );
          return StoryCanvas(
            maxWidth: 720,
            child: _NavigationDrawerPlayground(
              width: width,
              showHeader: showHeader,
              showFooter: showFooter,
              showIcons: showIcons,
            ),
          );
        },
      ),
    ],
  );
}

class _NavigationDrawerPlayground extends StatefulWidget {
  const _NavigationDrawerPlayground({
    required this.width,
    required this.showHeader,
    required this.showFooter,
    required this.showIcons,
  });

  final double width;
  final bool showHeader;
  final bool showFooter;
  final bool showIcons;

  @override
  State<_NavigationDrawerPlayground> createState() =>
      _NavigationDrawerPlaygroundState();
}

class _NavigationDrawerPlaygroundState
    extends State<_NavigationDrawerPlayground> {
  static const _items = ['Home', 'Projects', 'Villagers', 'Settings'];
  static const _icons = [
    StoryIcons.home,
    StoryIcons.edit,
    StoryIcons.favorite,
    StoryIcons.settings,
  ];
  int _selected = 0;
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 420,
          child: Align(
            alignment: Alignment.topLeft,
            child: ACUINavigationDrawer(
              width: widget.width,
              header: widget.showHeader
                  ? const Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Island Menu',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 4),
                          StoryCaption('Sidebar navigation'),
                        ],
                      ),
                    )
                  : null,
              footer: widget.showFooter
                  ? const Padding(
                      padding: EdgeInsets.all(16),
                      child: StoryCaption('Widgetbook catalog'),
                    )
                  : null,
              children: [
                for (var i = 0; i < _items.length; i++)
                  ACUINavigationDrawerItem(
                    label: _items[i],
                    selected: i == _selected,
                    icon: widget.showIcons
                        ? ACUIIcon(
                            _icons[i],
                            size: 18,
                            color: i == _selected
                                ? ACUIReferenceColors.sidebarInk
                                : theme.bodyTextColor,
                          )
                        : null,
                    onTap: () => setState(() {
                      _selected = i;
                      _taps++;
                    }),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        StoryCaption('Selected: ${_items[_selected]} · taps: $_taps'),
      ],
    );
  }
}

WidgetbookComponent buildMenuStories() {
  return WidgetbookComponent(
    name: 'ACUIMenu',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final showLeading = context.knobs.boolean(
            label: 'Leading icons',
            initialValue: true,
          );
          final showTrailing = context.knobs.boolean(
            label: 'Trailing tag',
            initialValue: true,
          );
          return StoryCanvas(
            child: _MenuPlayground(
              showLeading: showLeading,
              showTrailing: showTrailing,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            maxWidth: 560,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: 260,
                  child: IgnorePointer(
                    child: ACUIMenu<String>(
                      position: Offset(16, 16),
                      items: [
                        ACUIMenuItem(
                          label: 'Copy',
                          value: 'copy',
                          leading: ACUIIcon(StoryIcons.edit, size: 18),
                        ),
                        ACUIMenuItem(label: 'Paste', value: 'paste'),
                        ACUIMenuItem(
                          label: 'Delete',
                          value: 'delete',
                          leading: ACUIIcon(StoryIcons.delete, size: 18),
                          trailing: ACUIBadge(
                            label: '!',
                            size: ACUIBadgeSize.small,
                            islandColor: ACUIIslandColor.appRed,
                            standalone: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const StoryCaption(
                  'Static open-menu preview. Use Playground to open the live '
                  'overlay route.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _MenuPlayground extends StatefulWidget {
  const _MenuPlayground({
    required this.showLeading,
    required this.showTrailing,
  });

  final bool showLeading;
  final bool showTrailing;

  @override
  State<_MenuPlayground> createState() => _MenuPlaygroundState();
}

class _MenuPlaygroundState extends State<_MenuPlayground> {
  String? _selected;
  int _opens = 0;

  Future<void> _openMenu() async {
    setState(() => _opens++);
    final result = await showACUIMenu<String>(
      context: context,
      position: const Offset(40, 80),
      items: [
        ACUIMenuItem(
          label: 'Copy',
          value: 'copy',
          leading: widget.showLeading
              ? const ACUIIcon(StoryIcons.edit, size: 18)
              : null,
        ),
        ACUIMenuItem(
          label: 'Paste',
          value: 'paste',
          leading: widget.showLeading
              ? const ACUIIcon(StoryIcons.add, size: 18)
              : null,
        ),
        ACUIMenuItem(
          label: 'Delete',
          value: 'delete',
          leading: widget.showLeading
              ? const ACUIIcon(StoryIcons.delete, size: 18)
              : null,
          trailing: widget.showTrailing
              ? const ACUIBadge(
                  label: '!',
                  size: ACUIBadgeSize.small,
                  islandColor: ACUIIslandColor.appRed,
                  standalone: true,
                )
              : null,
        ),
      ],
    );
    if (!mounted) return;
    setState(() {
      if (result != null) _selected = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(onPressed: _openMenu, child: const Text('Open menu')),
        const SizedBox(height: 16),
        StoryCaption(
          _selected == null
              ? 'No action selected yet · opened $_opens time(s)'
              : 'Selected action: $_selected · opened $_opens time(s)',
        ),
      ],
    );
  }
}
