import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';
import 'buttons_page.dart';
import 'forms_page.dart';
import 'navigation_page.dart';
import 'dialogs_page.dart';
import 'lists_page.dart';
import 'misc_page.dart';
import 'themes_page.dart';
import 'new_components_page.dart';
import 'utilities_page.dart';
import 'layout_examples_page.dart';
import 'ac_game_components_page.dart';
import 'navigation_transitions_page.dart';
import 'scaffolds_page.dart';
import 'data_tables_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    required this.currentTheme,
    required this.onThemeChanged,
    required this.soundEnabled,
    required this.onSoundToggle,
    super.key,
  });

  final String currentTheme;
  final ValueChanged<String> onThemeChanged;
  final bool soundEnabled;
  final VoidCallback onSoundToggle;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  List<Widget> get _pages => [
    const ComponentsOverviewPage(),
    const ButtonsPage(),
    const FormsPage(),
    const NavigationPage(),
    const DialogsPage(),
    const ListsPage(),
    const MiscPage(),
    ThemesPage(
      currentTheme: widget.currentTheme,
      onThemeChanged: widget.onThemeChanged,
    ),
    const NewComponentsPage(),
    const UtilitiesPage(),
    const LayoutExamplesPage(),
    const ACGameComponentsPage(),
    const NavigationTransitionsPage(),
    const ScaffoldsPage(),
    const DataTablesPage(),
  ];

  final List<String> _pageTitles = const [
    'Overview',
    'Buttons',
    'Forms',
    'Navigation',
    'Dialogs',
    'Lists',
    'Misc',
    'Themes',
    'New Components',
    'Utilities',
    'Layouts',
    'Game Components',
    'Navigation & Transitions',
    'Scaffolds',
    'Data Tables',
  ];

  static const List<(String, List<int>)> _navGroups = [
    ('Components', [0, 1, 2, 3, 4, 5, 6]),
    ('Theming', [7]),
    ('New', [8, 9, 10]),
    ('Game & Patterns', [11, 12, 13, 14]),
  ];

  void _select(int index) => setState(() => _currentIndex = index);

  Widget _buildSoundToggle() {
    return ACUIButton(
      onPressed: widget.onSoundToggle,
      variant: ACUIButtonVariant.text,
      size: ACUIButtonSize.small,
      child: Text(widget.soundEnabled ? 'Sound: on' : 'Sound: off'),
    );
  }

  ACUIDrawer _buildDrawer(BuildContext context, {required bool closeOnSelect}) {
    final theme = ACUITheme.of(context);
    return ACUIDrawer(
      width: 256,
      elevation: 0,
      backgroundColor: theme.surfaceColor,
      header: ACUIDrawerHeader(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Animal Crossing UI',
              style: ACUITextStyles.titleLarge.copyWith(color: theme.textColor),
            ),
            const SizedBox(height: ACUISpacing.xxs),
            Text(
              'Component demo',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textSecondaryColor,
              ),
            ),
          ],
        ),
      ),
      sections: [
        for (final group in _navGroups)
          ACUIDrawerSection(
            title: group.$1.toUpperCase(),
            showDivider: false,
            items: [
              for (final index in group.$2)
                ACUIDrawerItem(
                  title: _pageTitles[index],
                  isSelected: index == _currentIndex,
                  onTap: () {
                    if (closeOnSelect) Navigator.of(context).pop();
                    _select(index);
                  },
                ),
            ],
          ),
      ],
      footer: Text(
        'Animal Crossing UI demo',
        style: ACUITextStyles.bodySmall.copyWith(
          color: theme.textSecondaryColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktopNav = constraints.maxWidth >= 1024;
        final page = _pages[_currentIndex];

        if (isDesktopNav) {
          return ColoredBox(
            color: theme.backgroundColor,
            child: Row(
              children: [
                _buildDrawer(context, closeOnSelect: false),
                Expanded(
                  child: Column(
                    children: [
                      ACUIAppBar(
                        title: Text(_pageTitles[_currentIndex]),
                        backgroundColor: theme.surfaceColor,
                        actions: [_buildSoundToggle()],
                      ),
                      Expanded(child: page),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return ColoredBox(
          color: theme.backgroundColor,
          child: Column(
            children: [
              ACUIAppBar(
                title: Text(_pageTitles[_currentIndex]),
                backgroundColor: theme.surfaceColor,
                leading: ACUIButton(
                  onPressed: () => showACUIDrawer(
                    context: context,
                    drawer: _buildDrawer(context, closeOnSelect: true),
                  ),
                  variant: ACUIButtonVariant.text,
                  size: ACUIButtonSize.small,
                  child: const Text('Menú'),
                ),
                actions: [_buildSoundToggle()],
              ),
              Expanded(child: page),
            ],
          ),
        );
      },
    );
  }
}

class ComponentsOverviewPage extends StatelessWidget {
  const ComponentsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Animal Crossing UI',
            subtitle:
                'A Flutter component library inspired by island life, built without Material or Cupertino.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'Features',
            description: 'Everything included in the library.',
            content: ResponsiveGrid(
              minItemWidth: 230,
              maxColumns: 3,
              children: [
                _buildFeatureCard(
                  theme,
                  'Island Design',
                  'Soft pastel palettes, rounded shapes and warm surfaces.',
                ),
                _buildFeatureCard(
                  theme,
                  'Pure Flutter',
                  'No Material or Cupertino widgets required.',
                ),
                _buildFeatureCard(
                  theme,
                  '40+ Components',
                  'Inputs, navigation, overlays, tables, layouts and more.',
                ),
                _buildFeatureCard(
                  theme,
                  'Light & Dark Themes',
                  'Character, seasonal and utility presets included.',
                ),
                _buildFeatureCard(
                  theme,
                  'Motion',
                  'Page transitions, loaders and playful animations.',
                ),
                _buildFeatureCard(
                  theme,
                  'Desktop Ready',
                  'Responsive helpers that scale from phone to desktop.',
                ),
              ],
            ),
          ),
          const ACUISection(
            title: 'Quick Start',
            content: ACUIBanner(
              type: ACUIBannerType.info,
              message:
                  'Pick a section from the navigation to explore every component in action.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    ACUIThemeData theme,
    String title,
    String description,
  ) {
    return ACUICard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ACUITextStyles.titleMedium.copyWith(color: theme.textColor),
          ),
          const SizedBox(height: ACUISpacing.xs),
          Text(
            description,
            style: ACUITextStyles.bodySmall.copyWith(
              color: theme.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
