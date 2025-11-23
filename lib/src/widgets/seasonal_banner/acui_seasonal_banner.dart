import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// Season types for the banner
enum Season { spring, summer, autumn, winter }

/// A seasonal banner widget with Animal Crossing style - celebrate the seasons! 🌸
/// Flat design without gradients or shadows.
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
    final isMobile = ACUIResponsive.isMobile(context);
    final iconSize = ACUIResponsive.value<double>(
      context: context,
      mobile: 36.0,
      tablet: 42.0,
      desktop: 48.0,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? ACUISpacing.md : ACUISpacing.lg),
      decoration: BoxDecoration(
        color: _getSeasonColor(),
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Row(
        children: [
          if (showIcon) ...[
            Text(_getSeasonEmoji(), style: TextStyle(fontSize: iconSize)),
            SizedBox(width: isMobile ? ACUISpacing.sm : ACUISpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _getSeasonName(),
                  style:
                      (isMobile
                              ? ACUITextStyles.headlineSmall
                              : ACUITextStyles.headlineMedium)
                          .copyWith(
                            color: theme.surfaceColor,
                            fontWeight: FontWeight.w700,
                          ),
                ),
                if (message != null) ...[
                  const SizedBox(height: ACUISpacing.xs),
                  Text(
                    message!,
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.surfaceColor,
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

  Color _getSeasonColor() {
    switch (season) {
      case Season.spring:
        return const Color(0xFFFFB7C5); // Cherry blossom pink
      case Season.summer:
        return const Color(0xFF87CEEB); // Sky blue
      case Season.autumn:
        return const Color(0xFFFF8C42); // Orange
      case Season.winter:
        return const Color(0xFFB0E0E6); // Powder blue
    }
  }
}
