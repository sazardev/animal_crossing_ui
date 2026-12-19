import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class ListsPage extends StatelessWidget {
  const ListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Lists & Grids',
            subtitle: 'List tiles, responsive grids and cards.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'List Tiles',
            description: 'Tappable rows with title and subtitle.',
            content: ACUICard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ACUIListTile(
                    title: const Text('Home'),
                    subtitle: const Text('Your main page'),
                    onTap: () => showACUISnackbar(
                      context: context,
                      message: 'Home tapped',
                    ),
                  ),
                  const ACUIDivider(),
                  ACUIListTile(
                    title: const Text('Settings'),
                    subtitle: const Text('Configure your app'),
                    onTap: () => showACUISnackbar(
                      context: context,
                      message: 'Settings tapped',
                    ),
                  ),
                  const ACUIDivider(),
                  ACUIListTile(
                    title: const Text('About'),
                    subtitle: const Text('App information'),
                    onTap: () => showACUISnackbar(
                      context: context,
                      message: 'About tapped',
                    ),
                  ),
                ],
              ),
            ),
          ),
          ACUISection(
            title: 'Grid View',
            description: 'Responsive card grid across screen sizes.',
            content: ResponsiveGrid(
              minItemWidth: 150,
              maxColumns: 4,
              children: List.generate(
                8,
                (index) => SizedBox(
                  height: 112,
                  child: ACUICard(
                    hoverable: true,
                    onTap: () => showACUISnackbar(
                      context: context,
                      message: 'Item ${index + 1} tapped',
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${index + 1}',
                            style: ACUITextStyles.displaySmall.copyWith(
                              color: theme.textColor,
                            ),
                          ),
                          Text(
                            'Item',
                            style: ACUITextStyles.bodySmall.copyWith(
                              color: theme.textSecondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          ACUISection(
            title: 'Cards',
            description: 'Standard and tinted card variants.',
            content: ResponsiveGrid(
              minItemWidth: 260,
              maxColumns: 2,
              children: [
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Standard Card',
                        style: ACUITextStyles.titleLarge.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      Text(
                        'Cards are great for grouping related content.',
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                    ],
                  ),
                ),
                ACUICard(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tinted Card',
                        style: ACUITextStyles.titleLarge.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      Text(
                        'Use tinted backgrounds to highlight a section.',
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
