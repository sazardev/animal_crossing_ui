import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class MiscPage extends StatefulWidget {
  const MiscPage({super.key});

  @override
  State<MiscPage> createState() => _MiscPageState();
}

class _MiscPageState extends State<MiscPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Loading, Progress & Misc',
            subtitle:
                'Loading animations, progress indicators, dividers and colors.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'Loading Animations',
            description: 'Six built-in animation styles.',
            content: ResponsiveGrid(
              minItemWidth: 250,
              maxColumns: 3,
              children: [
                _buildLoadingCard(
                  theme,
                  'Classic Spinner',
                  const ACUILoadingSpinner(
                    style: ACUILoadingStyle.spinner,
                    size: 50,
                  ),
                ),
                _buildLoadingCard(
                  theme,
                  'Thinking Dots',
                  const ACUILoadingSpinner(
                    style: ACUILoadingStyle.dots,
                    size: 50,
                  ),
                ),
                _buildLoadingCard(
                  theme,
                  'Typing Animation',
                  const ACUILoadingSpinner(
                    style: ACUILoadingStyle.typing,
                    text: 'Setting up your island...',
                    size: 50,
                  ),
                ),
                _buildLoadingCard(
                  theme,
                  'Falling Letters',
                  const ACUILoadingSpinner(
                    style: ACUILoadingStyle.fallingLetters,
                    text: 'LOADING',
                    size: 40,
                  ),
                ),
                _buildLoadingCard(
                  theme,
                  'Pulsing Leaf',
                  const ACUILoadingSpinner(
                    style: ACUILoadingStyle.leaf,
                    size: 60,
                  ),
                ),
                _buildLoadingCard(
                  theme,
                  'Bouncing Bells',
                  const ACUILoadingSpinner(
                    style: ACUILoadingStyle.bells,
                    size: 50,
                  ),
                ),
              ],
            ),
          ),
          const ACUISection(
            title: 'Progress Indicators',
            description: 'Linear progress bars at different values.',
            content: Column(
              children: [
                ACUILinearProgress(),
                SizedBox(height: ACUISpacing.sm),
                ACUILinearProgress(value: 0.5),
                SizedBox(height: ACUISpacing.sm),
                ACUILinearProgress(value: 0.8),
              ],
            ),
          ),
          ACUISection(
            title: 'Dividers',
            description: 'Horizontal and vertical dividers.',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Content above divider',
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.sm),
                const ACUIDivider(),
                const SizedBox(height: ACUISpacing.sm),
                Text(
                  'Content below divider',
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Left',
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                    ),
                    const ACUIVerticalDivider(width: 40),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Center',
                          style: ACUITextStyles.bodyMedium.copyWith(
                            color: theme.textColor,
                          ),
                        ),
                      ),
                    ),
                    const ACUIVerticalDivider(width: 40),
                    Expanded(
                      child: Text(
                        'Right',
                        textAlign: TextAlign.right,
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Animations',
            description: 'Bounce animation toggle.',
            content: Column(
              children: [
                ACUIButton(
                  onPressed: () {
                    setState(() => _isLoading = !_isLoading);
                  },
                  child: Text(
                    _isLoading ? 'Stop Animation' : 'Start Animation',
                  ),
                ),
                if (_isLoading) ...[
                  const SizedBox(height: ACUISpacing.lg),
                  ACUIBounceAnimation(
                    child: Text(
                      'Bounce',
                      style: ACUITextStyles.titleLarge.copyWith(
                        color: theme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          ACUISection(
            title: 'Theme Colors',
            description: 'Colors resolved from the active theme.',
            content: ResponsiveGrid(
              minItemWidth: 160,
              maxColumns: 3,
              children: [
                _buildColorSwatch('Primary', theme.primaryColor),
                _buildColorSwatch('Secondary', theme.secondaryColor),
                _buildColorSwatch('Success', theme.successColor),
                _buildColorSwatch('Warning', theme.warningColor),
                _buildColorSwatch('Error', theme.errorColor),
                _buildColorSwatch('Info', theme.infoColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCard(ACUIThemeData theme, String title, Widget spinner) {
    return ACUICard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ACUITextStyles.titleMedium.copyWith(color: theme.textColor),
          ),
          const SizedBox(height: ACUISpacing.md),
          SizedBox(height: 90, child: Center(child: spinner)),
        ],
      ),
    );
  }

  Widget _buildColorSwatch(String label, Color color) {
    return Container(
      height: 64,
      padding: const EdgeInsets.all(ACUISpacing.sm),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
      ),
      child: Center(
        child: Text(
          label,
          style: ACUITextStyles.bodyMedium.copyWith(
            color: ACUIColors.surfaceLight,
          ),
        ),
      ),
    );
  }
}
