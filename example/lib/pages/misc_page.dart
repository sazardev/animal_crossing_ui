import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Loading Animations 🎮',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            'Animal Crossing-inspired loading styles!',
            style: ACUITextStyles.bodyMedium.copyWith(
              color: theme.textSecondaryColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.lg),

          // Spinner style
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Classic Spinner',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                const Center(
                  child: ACUILoadingSpinner(
                    style: ACUILoadingStyle.spinner,
                    size: 50,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          // Dots style (thinking)
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Thinking Dots',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                const Center(
                  child: ACUILoadingSpinner(
                    style: ACUILoadingStyle.dots,
                    size: 50,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          // Typing animation
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Typing Animation',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                Center(
                  child: ACUILoadingSpinner(
                    style: ACUILoadingStyle.typing,
                    text: 'Setting up your island...',
                    size: 50,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          // Falling letters
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Falling Letters',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                const Center(
                  child: ACUILoadingSpinner(
                    style: ACUILoadingStyle.fallingLetters,
                    text: 'LOADING',
                    size: 40,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          // Leaf animation
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pulsing Leaf 🍃',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                const Center(
                  child: ACUILoadingSpinner(
                    style: ACUILoadingStyle.leaf,
                    size: 60,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          // Bells animation
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bouncing Bells 🔔',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                const Center(
                  child: ACUILoadingSpinner(
                    style: ACUILoadingStyle.bells,
                    size: 50,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Progress Indicators',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          const ACUILinearProgress(),
          const SizedBox(height: ACUISpacing.sm),
          const ACUILinearProgress(value: 0.5),
          const SizedBox(height: ACUISpacing.sm),
          const ACUILinearProgress(value: 0.8),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Dividers',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          Text(
            'Content above divider',
            style: ACUITextStyles.bodyMedium.copyWith(color: theme.textColor),
          ),
          const SizedBox(height: ACUISpacing.sm),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            'Content below divider',
            style: ACUITextStyles.bodyMedium.copyWith(color: theme.textColor),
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
              ACUIVerticalDivider(width: 40),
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
              ACUIVerticalDivider(width: 40),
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

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Animations',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          Center(
            child: ACUIButton(
              onPressed: () {
                setState(() => _isLoading = !_isLoading);
              },
              child: Text(_isLoading ? 'Stop Animation' : 'Start Animation'),
            ),
          ),

          if (_isLoading) ...[
            const SizedBox(height: ACUISpacing.lg),
            const Center(
              child: ACUIBounceAnimation(
                child: Text('🌟', style: TextStyle(fontSize: 48)),
              ),
            ),
          ],

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Theme Colors',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIGridView(
            crossAxisCount: 2,
            childAspectRatio: 3,
            children: [
              _buildColorSwatch('Primary', theme.primaryColor),
              _buildColorSwatch('Secondary', theme.secondaryColor),
              _buildColorSwatch('Success', theme.successColor),
              _buildColorSwatch('Warning', theme.warningColor),
              _buildColorSwatch('Error', theme.errorColor),
              _buildColorSwatch('Info', theme.infoColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorSwatch(String label, Color color) {
    return Container(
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
