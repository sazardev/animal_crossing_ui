import 'package:flutter/widgets.dart' hide IconTheme, IconThemeData;
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:hugeicons/hugeicons.dart';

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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tab Bar',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUITabBar(
            tabs: const ['Home', 'Profile', 'Settings'],
            currentIndex: _tabIndex,
            onTabSelected: (index) => setState(() => _tabIndex = index),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUICard(
            child: ACUITabView(
              currentIndex: _tabIndex,
              children: [
                _buildTabContent(
                  'Home Tab Content',
                  HugeIcons.strokeRoundedHome01,
                ),
                _buildTabContent(
                  'Profile Tab Content',
                  HugeIcons.strokeRoundedUser,
                ),
                _buildTabContent(
                  'Settings Tab Content',
                  HugeIcons.strokeRoundedSettings01,
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Chips',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          Wrap(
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

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Avatars & Badges',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          Row(
            children: [
              ACUIAvatar(
                child: Text(
                  'AC',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.surfaceColor,
                  ),
                ),
              ),
              const SizedBox(width: ACUISpacing.md),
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
              const SizedBox(width: ACUISpacing.md),
              const ACUIBadge(
                showBadge: true,
                child: Text('🔔', style: TextStyle(fontSize: 32)),
              ),
            ],
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Menu',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIButton(
            onPressed: () async {
              final result = await showACUIMenu<String>(
                context: context,
                position: const Offset(100, 200),
                items: [
                  ACUIMenuItem(value: 'copy', label: 'Copy'),
                  ACUIMenuItem(value: 'paste', label: 'Paste'),
                  ACUIMenuItem(value: 'delete', label: 'Delete'),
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
        ],
      ),
    );
  }

  Widget _buildTabContent(String text, IconData iconData) {
    final theme = ACUITheme.of(context);
    return Padding(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        children: [
          HugeIcon(icon: iconData, color: theme.primaryColor, size: 48),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            text,
            style: ACUITextStyles.bodyLarge.copyWith(color: theme.textColor),
          ),
        ],
      ),
    );
  }
}
