import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

/// Layout Examples Page - Real-world layout pattern demonstrations!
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
        Container(
          width: double.infinity,
          color: theme.surfaceColor,
          padding: const EdgeInsets.symmetric(
            horizontal: ACUISpacing.md,
            vertical: ACUISpacing.sm,
          ),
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
        Expanded(child: _buildSelectedExample()),
      ],
    );
  }

  Widget _buildSelectedExample() {
    return switch (_selectedExample) {
      0 => _buildFormLayoutExample(),
      1 => _buildCardGridExample(),
      2 => _buildSectionedListExample(),
      3 => _buildCenteredContentExample(),
      4 => _buildHeroHeaderExample(),
      _ => _buildFormLayoutExample(),
    };
  }

  Widget _buildFormLayoutExample() {
    final theme = ACUITheme.of(context);
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ACUILayouts.form(
            children: [
              Text(
                'Welcome Back',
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
                  color: theme.textColor.withValues(alpha: 0.7),
                ),
                textAlign: TextAlign.center,
              ),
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
                      allowClear: true,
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
                    message: 'Welcome to your island!',
                  );
                },
                child: const Text('Sign In'),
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
                child: const Text('Create New Island'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardGridExample() {
    final fruits = [
      {'name': 'Apple', 'price': '100'},
      {'name': 'Orange', 'price': '100'},
      {'name': 'Peach', 'price': '150'},
      {'name': 'Cherry', 'price': '200'},
      {'name': 'Pear', 'price': '100'},
      {'name': 'Coconut', 'price': '250'},
      {'name': 'Lemon', 'price': '150'},
      {'name': 'Banana', 'price': '120'},
      {'name': 'Grapes', 'price': '180'},
    ];

    final theme = ACUITheme.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            ACUISpacing.lg,
            ACUISpacing.lg,
            ACUISpacing.lg,
            ACUISpacing.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Fruit Market',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: ACUISpacing.xs),
              Text(
                'Fresh fruits from your island',
                style: TextStyle(
                  fontSize: 16,
                  color: theme.textColor.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth < 520
                      ? 1
                      : constraints.maxWidth < 900
                      ? 2
                      : 4;
                  return ACUILayouts.cardGrid(
                    itemCount: fruits.length,
                    columns: columns,
                    itemBuilder: (context, index) {
                      final fruit = fruits[index];
                      return ACUICard(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              fruit['name']!,
                              style: TextStyle(
                                fontSize: 18,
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
                                  message: 'Added ${fruit['name']} to basket!',
                                );
                              },
                              child: const Text('Buy'),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionedListExample() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ACUILayouts.sectionedList(
          sections: [
            ACUILayoutSection(
              title: 'ISLAND SETTINGS',
              items: [
                ACUIListTile(
                  title: const Text('Island Name'),
                  subtitle: const Text('Paradise Island'),
                  onTap: () {
                    showACUIDialog<void>(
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
                                message: 'Island name updated!',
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
                  title: const Text('Island Tune'),
                  subtitle: const Text('Tap to customize'),
                  onTap: () {
                    showACUISnackbar(
                      context: context,
                      message: 'Island tune editor - Coming soon!',
                    );
                  },
                ),
                ACUIListTile(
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
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Switch to dark theme'),
                  trailing: ACUISwitch(value: false, onChanged: (value) {}),
                ),
                ACUIListTile(
                  title: const Text('Notifications'),
                  subtitle: const Text('Push notifications'),
                  trailing: ACUISwitch(value: true, onChanged: (value) {}),
                ),
                ACUIListTile(
                  title: const Text('Sound Effects'),
                  subtitle: const Text('In-app sounds'),
                  trailing: ACUISwitch(value: true, onChanged: (value) {}),
                ),
              ],
            ),
            ACUILayoutSection(
              title: 'ACCOUNT',
              items: [
                ACUIListTile(
                  title: const Text('Profile'),
                  subtitle: const Text('Edit your profile'),
                  onTap: () {},
                ),
                ACUIListTile(
                  title: const Text('Privacy & Security'),
                  subtitle: const Text('Manage your privacy'),
                  onTap: () {},
                ),
                ACUIListTile(
                  title: const Text('Help & Support'),
                  subtitle: const Text('Get help'),
                  onTap: () {},
                ),
                ACUIListTile(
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
        ),
      ),
    );
  }

  Widget _buildCenteredContentExample() {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: ACUILayouts.centered(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ACUIEmptyState(
                    title: 'No Islands Yet',
                    message:
                        'Start your adventure by creating your first island. Build, decorate, and make it your own.',
                    actionLabel: 'Create Island',
                    action: () {
                      showACUIDialog<void>(
                        context: context,
                        builder: (context) => ACUIDialog(
                          title: const Text('Create New Island'),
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
                                    child: Text('Northern Hemisphere'),
                                  ),
                                  ACUIDropdownItem(
                                    value: 'south',
                                    child: Text('Southern Hemisphere'),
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
                                  message: 'Island created! Welcome home!',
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
                  const ACUIBanner(
                    type: ACUIBannerType.info,
                    message:
                        'Pro tip: Choose your hemisphere carefully. It affects seasons and events.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroHeaderExample() {
    final theme = ACUITheme.of(context);
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            children: [
              LayoutBuilder(
                builder: (context, constraints) => ACUILayouts.heroHeader(
                  height: constraints.maxWidth < 520 ? 320 : 280,
                  backgroundColor: theme.primaryColor,
                  content: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ACUIAvatar(
                        radius: 44,
                        backgroundColor: theme.surfaceColor,
                        child: Text(
                          'AC',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: theme.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      Text(
                        'Island Representative',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: theme.surfaceColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        'Paradise Island',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: theme.surfaceColor.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(ACUISpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ResponsiveGrid(
                      minItemWidth: 220,
                      maxColumns: 2,
                      children: [
                        ACUICard(
                          child: Column(
                            children: [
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
                                  color: theme.textColor.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ACUICard(
                          child: Column(
                            children: [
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
                                  color: theme.textColor.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ACUISpacing.lg),
                    const Text(
                      'Recent Achievements',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.md),
                    const ACUICard(
                      child: ACUIListTile(
                        title: Text('Fish Encyclopedia'),
                        subtitle: Text('Caught all 80 fish species!'),
                        trailing: ACUIBadge(label: 'NEW', child: SizedBox()),
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.sm),
                    const ACUICard(
                      child: ACUIListTile(
                        title: Text('Bug Master'),
                        subtitle: Text('Caught all 80 bug species!'),
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.sm),
                    const ACUICard(
                      child: ACUIListTile(
                        title: Text('Bellionaire'),
                        subtitle: Text('Earned 1,000,000 Bells!'),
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
        ),
      ),
    );
  }
}
