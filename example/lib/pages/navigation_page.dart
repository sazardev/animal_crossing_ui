import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Navigation',
            subtitle: 'Tabs, chips, avatars, badges and menus.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'Tab Bar',
            description: 'Tab bar synchronized with ACUITabView.',
            content: Column(
              children: [
                ACUITabBar(
                  tabs: const ['Home', 'Profile', 'Settings'],
                  currentIndex: _tabIndex,
                  onTabSelected: (index) => setState(() => _tabIndex = index),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUICard(
                  child: ACUITabView(
                    currentIndex: _tabIndex,
                    children: const [
                      _TabContent('Home Tab Content'),
                      _TabContent('Profile Tab Content'),
                      _TabContent('Settings Tab Content'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Chips',
            description: 'Removable and static chips.',
            content: Wrap(
              spacing: ACUISpacing.sm,
              runSpacing: ACUISpacing.sm,
              children: [
                ACUIChip(
                  label: Text(
                    'Apple',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                  onDeleted: () => showACUISnackbar(
                    context: context,
                    message: 'Apple deleted',
                  ),
                ),
                ACUIChip(
                  label: Text(
                    'Banana',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                  onDeleted: () => showACUISnackbar(
                    context: context,
                    message: 'Banana deleted',
                  ),
                ),
                ACUIChip(
                  label: Text(
                    'Cherry',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Avatars & Badges',
            description: 'Initial avatars and notification badges.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.md,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ACUIAvatar(
                  child: Text(
                    'AC',
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.surfaceColor,
                    ),
                  ),
                ),
                ACUIBadge(
                  label: '3',
                  child: ACUIAvatar(
                    radius: 24,
                    child: Text(
                      'JD',
                      style: ACUITextStyles.titleMedium.copyWith(
                        color: theme.surfaceColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Menu',
            description: 'Context menu positioned at an offset.',
            content: ACUIButton(
              onPressed: () async {
                final result = await showACUIMenu<String>(
                  context: context,
                  position: const Offset(100, 200),
                  items: [
                    const ACUIMenuItem(value: 'copy', label: 'Copy'),
                    const ACUIMenuItem(value: 'paste', label: 'Paste'),
                    const ACUIMenuItem(value: 'delete', label: 'Delete'),
                  ],
                );
                if (result != null && context.mounted) {
                  showACUISnackbar(
                    context: context,
                    message: 'Selected: $result',
                  );
                }
              },
              child: const Text('Show Menu'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Padding(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Center(
        child: Text(
          text,
          style: ACUITextStyles.bodyLarge.copyWith(color: theme.textColor),
        ),
      ),
    );
  }
}
