import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Season types for the banner
enum Season { spring, summer, autumn, winter }

/// A seasonal banner widget with Animal Crossing style - celebrate the seasons! 🌸
class ACUISeasonalBanner extends StatelessWidget {
  const ACUISeasonalBanner({
    required this.season,
    this.message,
    this.showIcon = true,
    super.key,
  });

  final Season season;
  final String? message;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ACUISpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _getSeasonGradient(),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Row(
        children: [
          if (showIcon) ...[
            Text(_getSeasonEmoji(), style: const TextStyle(fontSize: 48)),
            const SizedBox(width: ACUISpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getSeasonName(),
                  style: ACUITextStyles.headlineMedium.copyWith(
                    color: theme.surfaceColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (message != null) ...[
                  const SizedBox(height: ACUISpacing.xs),
                  Text(
                    message!,
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.surfaceColor.withOpacity(0.9),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getSeasonName() {
    switch (season) {
      case Season.spring:
        return 'Spring';
      case Season.summer:
        return 'Summer';
      case Season.autumn:
        return 'Autumn';
      case Season.winter:
        return 'Winter';
    }
  }

  String _getSeasonEmoji() {
    switch (season) {
      case Season.spring:
        return '🌸';
      case Season.summer:
        return '🌻';
      case Season.autumn:
        return '🍂';
      case Season.winter:
        return '❄️';
    }
  }

  List<Color> _getSeasonGradient() {
    switch (season) {
      case Season.spring:
        return [
          const Color(0xFFFFB7C5), // Cherry blossom pink
          const Color(0xFFE6B8E6), // Lavender
        ];
      case Season.summer:
        return [
          const Color(0xFF87CEEB), // Sky blue
          const Color(0xFFFFB347), // Sunset orange
        ];
      case Season.autumn:
        return [
          const Color(0xFFFF8C42), // Orange
          const Color(0xFFC0392B), // Red
        ];
      case Season.winter:
        return [
          const Color(0xFFB0E0E6), // Powder blue
          const Color(0xFFFFFAF0), // Snow white
        ];
    }
  }
}
