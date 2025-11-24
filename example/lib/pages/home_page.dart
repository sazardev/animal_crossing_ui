import 'package:flutter/widgets.dart' hide IconTheme, IconThemeData;
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:hugeicons/hugeicons.dart';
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
    super.key,
  });

  final String currentTheme;
  final ValueChanged<String> onThemeChanged;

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
    'New v0.4.0',
    'Utilities',
    'Layouts',
    'AC Game 🎮',
    'Nav & Transitions 🎬',
    'Scaffolds 🏗️',
    'Data Tables 📊',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      color: theme.backgroundColor,
      child: Column(
        children: [
          ACUIAppBar(
            title: Text(_pageTitles[_currentIndex]),
            backgroundColor: theme.primaryColor,
          ),
          Expanded(child: _pages[_currentIndex]),
          ACUIBottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            items: [
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedHome01),
                label: 'Overview',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(
                  HugeIcons.strokeRoundedGameController01,
                ),
                label: 'Buttons',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedNote),
                label: 'Forms',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedCompass),
                label: 'Nav',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedMessage01),
                label: 'Dialogs',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedFileView),
                label: 'Lists',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedStar),
                label: 'Misc',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedPaintBoard),
                label: 'Themes',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedSparkles),
                label: 'New',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedPackage),
                label: 'Utils',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedLayout01),
                label: 'Layouts',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(
                  HugeIcons.strokeRoundedGameController02,
                ),
                label: 'AC Game',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(
                  HugeIcons.strokeRoundedArrowMoveDownRight,
                ),
                label: 'Transitions',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedGrid),
                label: 'Scaffolds',
              ),
              ACUIBottomNavigationBarItem(
                icon: const _IconWrapper(HugeIcons.strokeRoundedTable01),
                label: 'Tables',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ComponentsOverviewPage extends StatelessWidget {
  const ComponentsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to Animal Crossing UI!',
            style: ACUITextStyles.displayMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),
          Text(
            'A Flutter component library inspired by Animal Crossing',
            style: ACUITextStyles.bodyLarge.copyWith(
              color: theme.textSecondaryColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Features',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIGridView(
            crossAxisCount: 2,
            children: [
              _buildFeatureCard(
                theme,
                HugeIcons.strokeRoundedPaintBrush02,
                'Beautiful Design',
                'Soft pastels and rounded shapes',
              ),
              _buildFeatureCard(
                theme,
                HugeIcons.strokeRoundedRocket,
                'Pure Flutter',
                'No Material or Cupertino',
              ),
              _buildFeatureCard(
                theme,
                HugeIcons.strokeRoundedPackage,
                '35+ Components',
                'Everything you need',
              ),
              _buildFeatureCard(
                theme,
                HugeIcons.strokeRoundedMoon02,
                'Dark Mode',
                'Built-in theme support',
              ),
              _buildFeatureCard(
                theme,
                HugeIcons.strokeRoundedSparkles,
                'Smooth Animations',
                'Delightful interactions',
              ),
              _buildFeatureCard(
                theme,
                HugeIcons.strokeRoundedTarget03,
                'Easy to Use',
                'Simple and intuitive API',
              ),
            ],
          ),

          const SizedBox(height: ACUISpacing.xl),

          ACUICard(
            color: theme.primaryColor.withValues(alpha: 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedIdea,
                      color: theme.textColor,
                      size: 24,
                    ),
                    const SizedBox(width: ACUISpacing.sm),
                    Text(
                      'Quick Start',
                      style: ACUITextStyles.titleLarge.copyWith(
                        color: theme.textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.sm),
                Text(
                  'Explore the tabs above to see all available components in action!',
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    ACUIThemeData theme,
    IconData iconData,
    String title,
    String description,
  ) {
    return ACUICard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          HugeIcon(icon: iconData, color: theme.primaryColor, size: 48),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            title,
            style: ACUITextStyles.titleMedium.copyWith(color: theme.textColor),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: ACUISpacing.xs),
          Text(
            description,
            style: ACUITextStyles.bodySmall.copyWith(
              color: theme.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Wrapper to make HugeIcon work with ACUIBottomNavigationBar's IconTheme
class _IconWrapper extends StatelessWidget {
  const _IconWrapper(this.iconData);

  final IconData iconData;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    return HugeIcon(
      icon: iconData,
      color: iconTheme.color ?? const Color(0xFF000000),
      size: iconTheme.size ?? 24,
    );
  }
}
