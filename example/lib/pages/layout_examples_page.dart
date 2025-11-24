import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

/// 🎨 Layout Examples Page - Real-world layout pattern demonstrations!
class LayoutExamplesPage extends StatefulWidget {
  const LayoutExamplesPage({super.key});

  @override
  State<LayoutExamplesPage> createState() => _LayoutExamplesPageState();
}

class _LayoutExamplesPageState extends State<LayoutExamplesPage> {
  int _selectedExample = 0;

  final List<String> _exampleTitles = [
    'Form Layout',
    'Card Grid',
    'Sectioned List',
    'Centered Content',
    'Hero Header',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Column(
      children: [
        // Tab selector
        Container(
          color: theme.surfaceColor,
          padding: const EdgeInsets.all(ACUISpacing.sm),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                _exampleTitles.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(right: ACUISpacing.xs),
                  child: ACUIButton(
                    onPressed: () => setState(() => _selectedExample = index),
                    variant: _selectedExample == index
                        ? ACUIButtonVariant.primary
                        : ACUIButtonVariant.secondary,
                    size: ACUIButtonSize.small,
                    child: Text(_exampleTitles[index]),
                  ),
                ),
              ),
            ),
          ),
        ),
        // Content
        Expanded(child: _buildSelectedExample()),
      ],
    );
  }

  Widget _buildSelectedExample() {
    return SingleChildScrollView(
      child: () {
        switch (_selectedExample) {
          case 0:
            return _buildFormLayoutExample();
          case 1:
            return _buildCardGridExample();
          case 2:
            return _buildSectionedListExample();
          case 3:
            return _buildCenteredContentExample();
          case 4:
            return _buildHeroHeaderExample();
          default:
            return _buildFormLayoutExample();
        }
      }(),
    );
  }

  // 📱 Form Layout Example - Login/Registration Screen
  Widget _buildFormLayoutExample() {
    final theme = ACUITheme.of(context);
    return ACUILayouts.form(
      children: [
        Text(
          'Welcome Back! 👋',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: theme.textColor,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          'Sign in to your island',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: theme.textColor.withValues(alpha: 0.7),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: ACUISpacing.lg),
        ACUICard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Account Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: ACUISpacing.md),
              ACUITextField(
                placeholder: 'Island name or email',
                onChanged: (value) {},
              ),
              const SizedBox(height: ACUISpacing.md),
              ACUITextField(
                placeholder: 'Password',
                obscureText: true,
                onChanged: (value) {},
              ),
              const SizedBox(height: ACUISpacing.sm),
              Row(
                children: [
                  ACUICheckbox(value: true, onChanged: (val) {}),
                  const SizedBox(width: ACUISpacing.xs),
                  const Text('Remember me'),
                ],
              ),
            ],
          ),
        ),
        ACUIButton(
          onPressed: () {
            showACUISnackbar(
              context: context,
              message: 'Welcome to your island! 🏝️',
            );
          },
          child: const Text('Sign In 🔐'),
        ),
        ACUIButton(
          variant: ACUIButtonVariant.text,
          onPressed: () {},
          child: const Text('Forgot password?'),
        ),
        const ACUIDivider(),
        ACUIButton(
          variant: ACUIButtonVariant.secondary,
          onPressed: () {},
          child: const Text('Create New Island 🌟'),
        ),
      ],
    );
  }

  // 🎴 Card Grid Example - Item Catalog
  Widget _buildCardGridExample() {
    final fruits = [
      {'emoji': '🍎', 'name': 'Apple', 'price': '100'},
      {'emoji': '🍊', 'name': 'Orange', 'price': '100'},
      {'emoji': '🍑', 'name': 'Peach', 'price': '150'},
      {'emoji': '🍒', 'name': 'Cherry', 'price': '200'},
      {'emoji': '🍐', 'name': 'Pear', 'price': '100'},
      {'emoji': '🥥', 'name': 'Coconut', 'price': '250'},
      {'emoji': '🍋', 'name': 'Lemon', 'price': '150'},
      {'emoji': '🍌', 'name': 'Banana', 'price': '120'},
      {'emoji': '🍇', 'name': 'Grapes', 'price': '180'},
    ];

    final theme = ACUITheme.of(context);
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(ACUISpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Fruit Market 🏪',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: ACUISpacing.xs),
              Text(
                'Fresh fruits from your island!',
                style: TextStyle(
                  fontSize: 16,
                  color: theme.textColor.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ACUILayouts.cardGrid(
            itemCount: fruits.length,
            columns: ACUIResponsive.value(
              context: context,
              mobile: 2,
              tablet: 3,
              desktop: 4,
            ),
            itemBuilder: (context, index) {
              final fruit = fruits[index];
              final theme = ACUITheme.of(context);
              return ACUICard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(fruit['emoji']!, style: const TextStyle(fontSize: 48)),
                    const SizedBox(height: ACUISpacing.xs),
                    Text(
                      fruit['name']!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: theme.textColor,
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.xxs),
                    Text(
                      '${fruit['price']} Bells',
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textColor.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.sm),
                    ACUIButton(
                      size: ACUIButtonSize.small,
                      onPressed: () {
                        showACUISnackbar(
                          context: context,
                          message: 'Added ${fruit['name']} to basket! 🛒',
                        );
                      },
                      child: const Text('Buy'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // 📋 Sectioned List Example - Settings Screen
  Widget _buildSectionedListExample() {
    bool darkMode = false;
    bool notifications = true;
    bool sounds = true;

    return ACUILayouts.sectionedList(
      sections: [
        ACUILayoutSection(
          title: 'ISLAND SETTINGS',
          items: [
            ACUIListTile(
              leading: const Text('🏝️', style: TextStyle(fontSize: 24)),
              title: const Text('Island Name'),
              subtitle: const Text('Paradise Island'),
              onTap: () {
                showACUIDialog(
                  context: context,
                  builder: (context) => ACUIDialog(
                    title: const Text('Change Island Name'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ACUITextField(
                          placeholder: 'Enter new name...',
                          onChanged: (value) {},
                        ),
                      ],
                    ),
                    actions: [
                      ACUIButton(
                        variant: ACUIButtonVariant.text,
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      ACUIButton(
                        onPressed: () {
                          Navigator.pop(context);
                          showACUISnackbar(
                            context: context,
                            message: 'Island name updated! 🎉',
                          );
                        },
                        child: const Text('Save'),
                      ),
                    ],
                  ),
                );
              },
            ),
            ACUIListTile(
              leading: const Text('🎵', style: TextStyle(fontSize: 24)),
              title: const Text('Island Tune'),
              subtitle: const Text('Tap to customize'),
              onTap: () {
                showACUISnackbar(
                  context: context,
                  message: 'Island tune editor - Coming soon! 🎶',
                );
              },
            ),
            ACUIListTile(
              leading: const Text('🎨', style: TextStyle(fontSize: 24)),
              title: const Text('Island Flag'),
              subtitle: const Text('Design your flag'),
              onTap: () {},
            ),
          ],
        ),
        ACUILayoutSection(
          title: 'APP SETTINGS',
          items: [
            ACUIListTile(
              leading: const Text('🌙', style: TextStyle(fontSize: 24)),
              title: const Text('Dark Mode'),
              subtitle: const Text('Switch to dark theme'),
              trailing: ACUISwitch(value: darkMode, onChanged: (value) {}),
            ),
            ACUIListTile(
              leading: const Text('🔔', style: TextStyle(fontSize: 24)),
              title: const Text('Notifications'),
              subtitle: const Text('Push notifications'),
              trailing: ACUISwitch(value: notifications, onChanged: (value) {}),
            ),
            ACUIListTile(
              leading: const Text('🔊', style: TextStyle(fontSize: 24)),
              title: const Text('Sound Effects'),
              subtitle: const Text('In-app sounds'),
              trailing: ACUISwitch(value: sounds, onChanged: (value) {}),
            ),
          ],
        ),
        ACUILayoutSection(
          title: 'ACCOUNT',
          items: [
            ACUIListTile(
              leading: const Text('👤', style: TextStyle(fontSize: 24)),
              title: const Text('Profile'),
              subtitle: const Text('Edit your profile'),
              onTap: () {},
            ),
            ACUIListTile(
              leading: const Text('🔒', style: TextStyle(fontSize: 24)),
              title: const Text('Privacy & Security'),
              subtitle: const Text('Manage your privacy'),
              onTap: () {},
            ),
            ACUIListTile(
              leading: const Text('❓', style: TextStyle(fontSize: 24)),
              title: const Text('Help & Support'),
              subtitle: const Text('Get help'),
              onTap: () {},
            ),
            ACUIListTile(
              leading: const Text('📋', style: TextStyle(fontSize: 24)),
              title: const Text('About'),
              subtitle: const Text('Version 0.4.0'),
              onTap: () {},
            ),
          ],
        ),
        ACUILayoutSection(
          title: 'DANGER ZONE',
          items: [
            ACUIListTile(
              leading: const Text('🚪', style: TextStyle(fontSize: 24)),
              title: const Text(
                'Log Out',
                style: TextStyle(color: Color(0xFFFF6B6B)),
              ),
              onTap: () {
                showACUIAlert(
                  context: context,
                  title: 'Log Out',
                  message: 'Are you sure you want to log out?',
                  confirmText: 'Log Out',
                  cancelText: 'Cancel',
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // 🎯 Centered Content Example - Empty State
  Widget _buildCenteredContentExample() {
    return ACUILayouts.centered(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ACUIEmptyState(
            icon: const Text('🏝️', style: TextStyle(fontSize: 100)),
            title: 'No Islands Yet!',
            message:
                'Start your adventure by creating your first island. Build, decorate, and make it your own!',
            actionLabel: 'Create Island',
            action: () {
              showACUIDialog(
                context: context,
                builder: (context) => ACUIDialog(
                  title: const Text('Create New Island 🌟'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Choose your island settings:'),
                      const SizedBox(height: ACUISpacing.md),
                      ACUITextField(
                        placeholder: 'Island name',
                        onChanged: (value) {},
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIDropdown<String>(
                        value: null,
                        hint: const Text('Choose hemisphere'),
                        items: const [
                          ACUIDropdownItem(
                            value: 'north',
                            child: Text('Northern Hemisphere 🌞'),
                          ),
                          ACUIDropdownItem(
                            value: 'south',
                            child: Text('Southern Hemisphere 🌙'),
                          ),
                        ],
                        onChanged: (value) {},
                      ),
                    ],
                  ),
                  actions: [
                    ACUIButton(
                      variant: ACUIButtonVariant.text,
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    ACUIButton(
                      onPressed: () {
                        Navigator.pop(context);
                        showACUISnackbar(
                          context: context,
                          message: 'Island created! Welcome home! 🏡',
                        );
                      },
                      child: const Text('Create'),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: ACUISpacing.xl),
          ACUIBanner(
            type: ACUIBannerType.info,
            message:
                'Pro tip: Choose your hemisphere carefully! It affects seasons and events. 🌍',
          ),
        ],
      ),
    );
  }

  // 🎪 Hero Header Example - Profile Page
  Widget _buildHeroHeaderExample() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: ACUISpacing.lg),
      child: Column(
        children: [
          ACUILayouts.heroHeader(
            height: 200,
            backgroundColor: ACUITheme.of(context).primaryColor,
            content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ACUIAvatar(
                  radius: 50,
                  backgroundColor: ACUITheme.of(context).surfaceColor,
                  child: const Text('👤', style: TextStyle(fontSize: 48)),
                ),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  'Island Representative',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: ACUITheme.of(context).surfaceColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.xs),
                Text(
                  'Paradise Island 🏝️',
                  style: TextStyle(
                    fontSize: 16,
                    color: ACUITheme.of(context).surfaceColor.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(ACUISpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Stats cards
                Row(
                  children: [
                    Expanded(
                      child: ACUICard(
                        child: Column(
                          children: [
                            const Text('⭐', style: TextStyle(fontSize: 32)),
                            const SizedBox(height: ACUISpacing.xs),
                            const Text(
                              '5 Stars',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Island Rating',
                              style: TextStyle(
                                fontSize: 14,
                                color: ACUITheme.of(
                                  context,
                                ).textColor.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: ACUISpacing.md),
                    Expanded(
                      child: ACUICard(
                        child: Column(
                          children: [
                            const Text('🌸', style: TextStyle(fontSize: 32)),
                            const SizedBox(height: ACUISpacing.xs),
                            const Text(
                              '245',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Days Played',
                              style: TextStyle(
                                fontSize: 14,
                                color: ACUITheme.of(
                                  context,
                                ).textColor.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.lg),
                // Achievements section
                const Text(
                  'Recent Achievements 🏆',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUICard(
                  child: ACUIListTile(
                    leading: const Text('🎣', style: TextStyle(fontSize: 32)),
                    title: const Text('Fish Encyclopedia'),
                    subtitle: const Text('Caught all 80 fish species!'),
                    trailing: ACUIBadge(label: 'NEW', child: Container()),
                  ),
                ),
                const SizedBox(height: ACUISpacing.sm),
                ACUICard(
                  child: ACUIListTile(
                    leading: const Text('🦋', style: TextStyle(fontSize: 32)),
                    title: const Text('Bug Master'),
                    subtitle: const Text('Caught all 80 bug species!'),
                  ),
                ),
                const SizedBox(height: ACUISpacing.sm),
                ACUICard(
                  child: ACUIListTile(
                    leading: const Text('💰', style: TextStyle(fontSize: 32)),
                    title: const Text('Bellionaire'),
                    subtitle: const Text('Earned 1,000,000 Bells!'),
                  ),
                ),
                const SizedBox(height: ACUISpacing.lg),
                ACUIButton(
                  onPressed: () {},
                  child: const Text('View All Achievements'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
