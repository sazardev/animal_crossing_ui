import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class ThemesPage extends StatelessWidget {
  const ThemesPage({
    required this.currentTheme,
    required this.onThemeChanged,
    super.key,
  });

  final String currentTheme;
  final ValueChanged<String> onThemeChanged;

  static final _emojiPattern = RegExp(
    r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}\u{FE0F}\u{200D}]',
    unicode: true,
  );

  static String _plainThemeName(String name) {
    return name
        .replaceAll(_emojiPattern, '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  @override
  Widget build(BuildContext context) {
    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Theme Gallery',
            subtitle:
                'Choose from character themes, seasonal palettes, or utility styles.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          _buildSection(
            context,
            'Character Themes',
            'Palettes inspired by Animal Crossing characters.',
            ACUIThemePresets.characterThemes,
          ),
          _buildSection(
            context,
            'Seasonal Themes',
            'Capture the mood of each season.',
            ACUIThemePresets.seasonalThemes,
          ),
          _buildSection(
            context,
            'Utility Themes',
            'Practical palettes for specific needs.',
            ACUIThemePresets.utilityThemes,
          ),
          const SizedBox(height: ACUISpacing.xl),
          _buildCustomThemeSection(context),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    String description,
    List<String> themeNames,
  ) {
    return ACUISection(
      title: title,
      description: description,
      content: Wrap(
        spacing: ACUISpacing.md,
        runSpacing: ACUISpacing.md,
        children: themeNames
            .map((name) => _buildThemeCard(context, name))
            .toList(),
      ),
    );
  }

  Widget _buildThemeCard(BuildContext context, String themeName) {
    final theme = ACUITheme.of(context);
    final isSelected = currentTheme == themeName;
    final themeData = ACUIThemePresets.getTheme(themeName, dark: theme.isDark);

    return ACUICard(
      hoverable: true,
      onTap: () => onThemeChanged(themeName),
      padding: const EdgeInsets.all(ACUISpacing.md),
      color: isSelected ? theme.primaryColor.withValues(alpha: 0.1) : null,
      borderColor: isSelected ? theme.primaryColor : theme.borderColor,
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                _buildColorDot(themeData.primaryColor),
                const SizedBox(width: ACUISpacing.xxs),
                _buildColorDot(themeData.secondaryColor),
                const SizedBox(width: ACUISpacing.xxs),
                _buildColorDot(themeData.successColor),
                const SizedBox(width: ACUISpacing.xxs),
                _buildColorDot(themeData.errorColor),
              ],
            ),
            const SizedBox(height: ACUISpacing.sm),
            Text(
              _plainThemeName(ACUIThemePresets.getThemeDisplayName(themeName)),
              style: ACUITextStyles.labelLarge.copyWith(
                color: theme.textColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(height: ACUISpacing.xxs),
              Text(
                'Active',
                style: ACUITextStyles.labelSmall.copyWith(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildColorDot(Color color) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _buildCustomThemeSection(BuildContext context) {
    final theme = ACUITheme.of(context);

    return ACUISection(
      title: 'Custom Themes',
      description: 'Create your own themes programmatically.',
      content: ACUICard(
        padding: const EdgeInsets.all(ACUISpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monochromatic Example',
              style: ACUITextStyles.titleMedium.copyWith(
                color: theme.textColor,
              ),
            ),
            const SizedBox(height: ACUISpacing.sm),
            Text(
              'ACUIThemePresets.monochromatic(\n'
              '  baseColor: Color(0xFF6B8E23),\n'
              '  dark: false,\n'
              ')',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textSecondaryColor,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: ACUISpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildColorDot(const Color(0xFF6B8E23)),
                const SizedBox(width: ACUISpacing.xs),
                Expanded(
                  child: Text(
                    'Creates a full theme from a single color',
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textSecondaryColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: ACUISpacing.lg),
            Text(
              'Custom Builder Example',
              style: ACUITextStyles.titleMedium.copyWith(
                color: theme.textColor,
              ),
            ),
            const SizedBox(height: ACUISpacing.sm),
            Text(
              'ACUIThemePresets.custom(\n'
              '  primaryColor: Color(0xFFFF6B9D),\n'
              '  secondaryColor: Color(0xFFC44569),\n'
              '  // ... customize everything!\n'
              ')',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textSecondaryColor,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: ACUISpacing.md),
            Text(
              'Full control over every color in the theme',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textSecondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
