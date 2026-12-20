import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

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
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: _TabsPlayground(
                activeShadow: activeShadow,
                showContainer: showContainer,
              ),
            ),
          );
        },
      ),
    ],
  );
}

class _TabsPlayground extends StatefulWidget {
  const _TabsPlayground({
    required this.activeShadow,
    required this.showContainer,
  });

  final bool activeShadow;
  final bool showContainer;

  @override
  State<_TabsPlayground> createState() => _TabsPlaygroundState();
}

class _TabsPlaygroundState extends State<_TabsPlayground> {
  static const _tabs = ['Overview', 'Items', 'Villagers'];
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
          onTabSelected: (index) => setState(() => _index = index),
          activeShadow: widget.activeShadow,
          showContainer: widget.showContainer,
        ),
        const SizedBox(height: 16),
        ACUITabView(
          currentIndex: _index,
          children: [
            for (final tab in _tabs)
              ACUICard(child: Text('Showing $tab content')),
          ],
        ),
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
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ACUIAppBar(
                title: Text(title.isEmpty ? 'Title' : title),
                centerTitle: centerTitle,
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
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 480),
              child: _BottomNavPlayground(),
            ),
          );
        },
      ),
    ],
  );
}

class _BottomNavPlayground extends StatefulWidget {
  const _BottomNavPlayground();

  @override
  State<_BottomNavPlayground> createState() => _BottomNavPlaygroundState();
}

class _BottomNavPlaygroundState extends State<_BottomNavPlayground> {
  static const _labels = ['Home', 'Design', 'Catalog', 'Settings'];
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIBottomNavigationBar(
          items: [
            for (final label in _labels)
              ACUIBottomNavigationBarItem(label: label),
          ],
          currentIndex: _index,
          onTap: (index) => setState(() => _index = index),
        ),
        const SizedBox(height: 16),
        ACUICard(child: Text('Page: ${_labels[_index]}')),
      ],
    );
  }
}

WidgetbookComponent buildDrawerStories() {
  return WidgetbookComponent(
    name: 'ACUIDrawer',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: SizedBox(
              height: 460,
              child: Align(
                alignment: Alignment.topLeft,
                child: ACUIDrawer(
                  header: const ACUIDrawerHeader(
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
                  ),
                  sections: [
                    ACUIDrawerSection(
                      title: 'EXPLORE',
                      items: [
                        ACUIDrawerItem(
                          title: 'Home',
                          subtitle: 'Island overview',
                          isSelected: true,
                          onTap: () {},
                        ),
                        ACUIDrawerItem(
                          title: 'Design',
                          subtitle: 'Colors, spacing and type',
                          onTap: () {},
                        ),
                        const ACUIDrawerItem(
                          title: 'Catalog',
                          subtitle: 'Disabled section',
                        ),
                      ],
                    ),
                    ACUIDrawerSection(
                      title: 'SETTINGS',
                      showDivider: false,
                      items: [
                        ACUIDrawerItem(
                          title: 'Preferences',
                          trailing: const ACUIBadge(
                            label: '3',
                            size: ACUIBadgeSize.small,
                            standalone: true,
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildDatePickerStories() {
  return WidgetbookComponent(
    name: 'ACUIDatePicker',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return const StoryCanvas(child: _DatePickerLauncher());
        },
      ),
    ],
  );
}

class _DatePickerLauncher extends StatefulWidget {
  const _DatePickerLauncher();

  @override
  State<_DatePickerLauncher> createState() => _DatePickerLauncherState();
}

class _DatePickerLauncherState extends State<_DatePickerLauncher> {
  DateTime? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () async {
            final date = await showACUIDatePicker(
              context: context,
              initialDate: _selected ?? DateTime(2026, 12, 19),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030, 12, 31),
            );
            if (!mounted || date == null) return;
            setState(() => _selected = date);
          },
          child: const Text('Open date picker'),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _selected == null
              ? 'No date selected yet.'
              : 'Selected: ${_selected!.year}-'
                    '${_selected!.month.toString().padLeft(2, '0')}-'
                    '${_selected!.day.toString().padLeft(2, '0')}',
        ),
      ],
    );
  }
}

WidgetbookComponent buildTimePickerStories() {
  return WidgetbookComponent(
    name: 'ACUITimePicker',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final use24Hour = context.knobs.boolean(
            label: '24-hour format',
            initialValue: false,
          );
          return StoryCanvas(
            child: _TimePickerLauncher(use24HourFormat: use24Hour),
          );
        },
      ),
    ],
  );
}

class _TimePickerLauncher extends StatefulWidget {
  const _TimePickerLauncher({required this.use24HourFormat});

  final bool use24HourFormat;

  @override
  State<_TimePickerLauncher> createState() => _TimePickerLauncherState();
}

class _TimePickerLauncherState extends State<_TimePickerLauncher> {
  TimeOfDay? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () async {
            final time = await showACUITimePicker(
              context: context,
              initialTime: _selected ?? const TimeOfDay(hour: 14, minute: 30),
              use24HourFormat: widget.use24HourFormat,
            );
            if (!mounted || time == null) return;
            setState(() => _selected = time);
          },
          child: const Text('Open time picker'),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _selected == null
              ? 'No time selected yet.'
              : 'Selected: ${_selected!.hour.toString().padLeft(2, '0')}:'
                    '${_selected!.minute.toString().padLeft(2, '0')}',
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
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: SizedBox(
              height: 420,
              child: Align(
                alignment: Alignment.topLeft,
                child: ACUINavigationDrawer(
                  header: const Padding(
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
                  ),
                  footer: const Padding(
                    padding: EdgeInsets.all(16),
                    child: StoryCaption('Widgetbook catalog'),
                  ),
                  children: [
                    ACUINavigationDrawerItem(
                      label: 'Home',
                      selected: true,
                      onTap: () {},
                    ),
                    ACUINavigationDrawerItem(label: 'Projects', onTap: () {}),
                    ACUINavigationDrawerItem(label: 'Villagers', onTap: () {}),
                    ACUINavigationDrawerItem(label: 'Settings', onTap: () {}),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildMenuStories() {
  return WidgetbookComponent(
    name: 'ACUIMenu',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return const StoryCanvas(child: _MenuPlayground());
        },
      ),
    ],
  );
}

class _MenuPlayground extends StatefulWidget {
  const _MenuPlayground();

  @override
  State<_MenuPlayground> createState() => _MenuPlaygroundState();
}

class _MenuPlaygroundState extends State<_MenuPlayground> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () async {
            final result = await showACUIMenu<String>(
              context: context,
              position: const Offset(40, 80),
              items: const [
                ACUIMenuItem(label: 'Copy', value: 'copy'),
                ACUIMenuItem(label: 'Paste', value: 'paste'),
                ACUIMenuItem(label: 'Delete', value: 'delete'),
              ],
            );
            if (!mounted || result == null) return;
            setState(() => _selected = result);
          },
          child: const Text('Open menu'),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _selected == null
              ? 'No action selected yet.'
              : 'Selected action: $_selected',
        ),
      ],
    );
  }
}

WidgetbookComponent buildScaffoldStories() {
  return WidgetbookComponent(
    name: 'ACUIScaffold',
    useCases: [
      WidgetbookUseCase(
        name: 'Simple',
        builder: (context) {
          return const StoryCanvas(
            child: SizedBox(
              height: 460,
              child: ACUIScaffold(
                type: ACUIScaffoldType.simple,
                title: 'Island Home',
                child: Center(child: Text('Welcome to your island')),
              ),
            ),
          );
        },
      ),
    ],
  );
}
