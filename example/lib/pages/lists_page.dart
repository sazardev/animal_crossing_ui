import 'package:flutter/widgets.dart' hide IconTheme, IconThemeData;
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:hugeicons/hugeicons.dart';

class ListsPage extends StatelessWidget {
  const ListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'List Tiles',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUICard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ACUIListTile(
                  leading: HugeIcon(
                    icon: HugeIcons.strokeRoundedHome01,
                    color: theme.primaryColor,
                    size: 24,
                  ),
                  title: Text(
                    'Home',
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                  subtitle: Text(
                    'Your main page',
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textSecondaryColor,
                    ),
                  ),
                  trailing: HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowRight01,
                    color: theme.textSecondaryColor,
                    size: 20,
                  ),
                  onTap: () => showACUISnackbar(
                    context: context,
                    message: 'Home tapped',
                  ),
                ),
                const ACUIDivider(),
                ACUIListTile(
                  leading: HugeIcon(
                    icon: HugeIcons.strokeRoundedSettings01,
                    color: theme.primaryColor,
                    size: 24,
                  ),
                  title: Text(
                    'Settings',
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                  subtitle: Text(
                    'Configure your app',
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textSecondaryColor,
                    ),
                  ),
                  trailing: HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowRight01,
                    color: theme.textSecondaryColor,
                    size: 20,
                  ),
                  onTap: () => showACUISnackbar(
                    context: context,
                    message: 'Settings tapped',
                  ),
                ),
                const ACUIDivider(),
                ACUIListTile(
                  leading: HugeIcon(
                    icon: HugeIcons.strokeRoundedInformationCircle,
                    color: theme.primaryColor,
                    size: 24,
                  ),
                  title: Text(
                    'About',
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                  subtitle: Text(
                    'App information',
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textSecondaryColor,
                    ),
                  ),
                  trailing: HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowRight01,
                    color: theme.textSecondaryColor,
                    size: 20,
                  ),
                  onTap: () => showACUISnackbar(
                    context: context,
                    message: 'About tapped',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Grid View',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIGridView(
            crossAxisCount: 3,
            children: List.generate(
              9,
              (index) => ACUICard(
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

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Cards',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUICard(
            color: theme.primaryColor.withValues(alpha: 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Card Title',
                  style: ACUITextStyles.titleLarge.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.sm),
                Text(
                  'This is a card with custom styling. Cards are great for grouping related content.',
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
}
