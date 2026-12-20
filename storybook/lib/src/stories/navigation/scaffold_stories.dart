import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildScaffoldStories() {
  return WidgetbookComponent(
    name: 'ACUIScaffold',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final type = context.knobs.object.dropdown<ACUIScaffoldType>(
            label: 'Layout type',
            options: ACUIScaffoldType.values,
            initialOption: ACUIScaffoldType.simple,
            labelBuilder: (value) => value.name,
          );
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island Home',
          );
          final showAppBar = context.knobs.boolean(
            label: 'Show app bar',
            initialValue: true,
          );
          final showBottomBar = context.knobs.boolean(
            label: 'Show bottom navigation',
            initialValue: false,
          );
          final showFab = context.knobs.boolean(
            label: 'Show floating action',
            initialValue: false,
          );
          return StoryCanvas(
            maxWidth: 1000,
            child: _ScaffoldFrame(
              child: _ScaffoldShowcase(
                type: type,
                title: title,
                showAppBar: showAppBar,
                showBottomBar: showBottomBar,
                showFab: showFab,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Types',
        builder: (context) {
          return StoryCanvas(
            maxWidth: 1000,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final type in ACUIScaffoldType.values)
                  StorySection(
                    label: type.name.toUpperCase(),
                    child: _ScaffoldFrame(
                      child: _ScaffoldShowcase(
                        type: type,
                        title: 'Island · ${type.name}',
                      ),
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

class _ScaffoldFrame extends StatelessWidget {
  const _ScaffoldFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return SizedBox(
      height: 420,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          border: Border.all(color: theme.borderColor, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

class _ScaffoldShowcase extends StatefulWidget {
  const _ScaffoldShowcase({
    required this.type,
    required this.title,
    this.showAppBar = true,
    this.showBottomBar = false,
    this.showFab = false,
  });

  final ACUIScaffoldType type;
  final String title;
  final bool showAppBar;
  final bool showBottomBar;
  final bool showFab;

  @override
  State<_ScaffoldShowcase> createState() => _ScaffoldShowcaseState();
}

class _ScaffoldShowcaseState extends State<_ScaffoldShowcase> {
  int _bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    Widget? child;
    var children = const <Widget>[];
    Widget? sidebarContent;
    Widget Function()? chatHeaderBuilder;
    Widget Function()? chatInputBuilder;
    Future<void> Function()? feedLoadMoreCallback;
    Future<void> Function()? feedRefreshCallback;

    switch (widget.type) {
      case ACUIScaffoldType.simple:
      case ACUIScaffoldType.withDrawer:
      case ACUIScaffoldType.form:
        child = _simpleContent(theme);
      case ACUIScaffoldType.split:
        child = _simpleContent(theme);
        sidebarContent = _splitSidebar(theme);
      case ACUIScaffoldType.dashboard:
        children = _dashboardCards(theme);
      case ACUIScaffoldType.list:
        children = _listRows(theme);
      case ACUIScaffoldType.gallery:
        children = _galleryTiles(theme);
      case ACUIScaffoldType.chat:
        children = _chatBubbles(theme);
        chatHeaderBuilder = _chatHeader;
        chatInputBuilder = _chatInput;
      case ACUIScaffoldType.feed:
        children = _feedCards(theme);
        feedLoadMoreCallback = _noopAsync;
        feedRefreshCallback = _noopAsync;
      case ACUIScaffoldType.settings:
        children = _settingsSections(theme);
    }

    return ACUIScaffold(
      type: widget.type,
      title: widget.title.isEmpty ? 'Island' : widget.title,
      showAppBar: widget.showAppBar,
      drawer: widget.type == ACUIScaffoldType.withDrawer
          ? _buildDrawer()
          : null,
      bottomNavigationBar: widget.showBottomBar
          ? ACUIBottomNavigationBar(
              items: const [
                ACUIBottomNavigationBarItem(label: 'Home'),
                ACUIBottomNavigationBarItem(label: 'Map'),
                ACUIBottomNavigationBarItem(label: 'Villagers'),
              ],
              currentIndex: _bottomIndex,
              onTap: (index) => setState(() => _bottomIndex = index),
            )
          : null,
      floatingActionButton: widget.showFab
          ? ACUIButton(
              size: ACUIButtonSize.small,
              onPressed: () {},
              child: const Text('+'),
            )
          : null,
      child: child,
      children: children,
      sidebarContent: sidebarContent,
      chatHeaderBuilder: chatHeaderBuilder,
      chatInputBuilder: chatInputBuilder,
      feedLoadMoreCallback: feedLoadMoreCallback,
      feedRefreshCallback: feedRefreshCallback,
    );
  }
}

Future<void> _noopAsync() async {}

ACUIDrawer _buildDrawer() {
  return ACUIDrawer(
    header: const ACUIDrawerHeader(
      child: Text(
        'Island Menu',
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
            onTap: () {},
          ),
          ACUIDrawerItem(
            title: 'Design',
            subtitle: 'Colors and type',
            onTap: () {},
          ),
          ACUIDrawerItem(
            title: 'Catalog',
            subtitle: 'All components',
            onTap: () {},
          ),
        ],
      ),
    ],
  );
}

Widget _simpleContent(ACUIThemeData theme) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      const ACUITitle('Welcome to your island', size: ACUITitleSize.large),
      const SizedBox(height: 16),
      ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Resident Services',
              style: ACUITextStyles.titleMedium.copyWith(
                color: theme.textColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Build bridges, decorate your plaza and invite friends over '
              'for a cup of tea.',
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          ACUIButton(onPressed: () {}, child: const Text('Open map')),
          ACUIButton(
            variant: ACUIButtonVariant.secondary,
            onPressed: () {},
            child: const Text('Invite friend'),
          ),
        ],
      ),
    ],
  );
}

Widget _splitSidebar(ACUIThemeData theme) {
  return ACUICard(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'SIDEBAR',
          style: ACUITextStyles.labelSmall.copyWith(
            color: theme.textMutedColor,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 12),
        const Text('Overview'),
        const SizedBox(height: 8),
        const Text('Villagers'),
        const SizedBox(height: 8),
        const Text('Museum'),
      ],
    ),
  );
}

List<Widget> _dashboardCards(ACUIThemeData theme) {
  const stats = [
    ('Bells', '14,800'),
    ('Villagers', '10'),
    ('Fossils', '42 / 60'),
    ('Rating', '5 stars'),
  ];
  return [
    for (final stat in stats)
      ACUICard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              stat.$1,
              style: ACUITextStyles.labelMedium.copyWith(
                color: theme.textMutedColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              stat.$2,
              style: ACUITextStyles.titleMedium.copyWith(
                color: theme.textColor,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
  ];
}

List<Widget> _listRows(ACUIThemeData theme) {
  return [
    for (var i = 0; i < 6; i++)
      ACUICard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(child: Text('Island project ${i + 1}')),
            Text(
              '${(i + 1) * 25}%',
              style: ACUITextStyles.labelMedium.copyWith(
                color: theme.textMutedColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
  ];
}

List<Widget> _galleryTiles(ACUIThemeData theme) {
  const tones = [
    ACUIIslandColor.appTeal,
    ACUIIslandColor.appPink,
    ACUIIslandColor.appYellow,
    ACUIIslandColor.appGreen,
    ACUIIslandColor.appBlue,
    ACUIIslandColor.appOrange,
    ACUIIslandColor.purple,
    ACUIIslandColor.appRed,
    ACUIIslandColor.yellowGreen,
  ];
  return [
    for (var i = 0; i < tones.length; i++)
      Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: tones[i].solid,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        ),
        padding: const EdgeInsets.all(8),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'Item ${i + 1}',
            style: ACUITextStyles.labelMedium.copyWith(
              color: tones[i].onSolid,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
  ];
}

List<Widget> _chatBubbles(ACUIThemeData theme) {
  const messages = [
    ('Isabelle', 'Welcome to the island!'),
    ('You', 'Thank you! Where is the museum?'),
    ('Isabelle', 'Just north of the plaza.'),
    ('You', 'Perfect, see you there.'),
  ];
  return [
    for (var i = 0; i < messages.length; i++)
      Align(
        alignment: i.isEven ? Alignment.centerLeft : Alignment.centerRight,
        child: FractionallySizedBox(
          widthFactor: 0.78,
          child: ACUICard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  messages[i].$1,
                  style: ACUITextStyles.labelSmall.copyWith(
                    color: theme.textMutedColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(messages[i].$2),
              ],
            ),
          ),
        ),
      ),
  ];
}

Widget _chatHeader() {
  return const Padding(
    padding: EdgeInsets.all(12),
    child: Text(
      'Chat with Isabelle',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    ),
  );
}

Widget _chatInput() {
  return const Padding(
    padding: EdgeInsets.all(12),
    child: ACUITextField(
      placeholder: 'Write a message...',
      size: ACUITextFieldSize.small,
    ),
  );
}

List<Widget> _feedCards(ACUIThemeData theme) {
  const authors = ['Isabelle', 'Tom Nook', 'Blathers', 'K.K. Slider'];
  return [
    for (var i = 0; i < authors.length; i++)
      ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              authors[i],
              style: ACUITextStyles.titleMedium.copyWith(
                color: theme.textColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text('Island update #${i + 1}: the plaza looks lovely today.'),
          ],
        ),
      ),
  ];
}

List<Widget> _settingsSections(ACUIThemeData theme) {
  return [
    ACUISection(
      title: 'Account',
      content: ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('Profile'),
            SizedBox(height: 8),
            Text('NookLink'),
          ],
        ),
      ),
    ),
    ACUISection(
      title: 'Gameplay',
      description: 'Tune how the island feels.',
      content: ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Vibration'),
            const SizedBox(height: 8),
            Text('Auto-save', style: TextStyle(color: theme.bodyTextColor)),
          ],
        ),
      ),
    ),
    const ACUISection(
      title: 'Notifications',
      content: ACUICard(child: Text('Island news and events')),
    ),
  ];
}
