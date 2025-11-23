import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';

/// Weather condition types
enum WeatherCondition { sunny, cloudy, rainy, snowy, clear }

/// A weather widget with Animal Crossing style - show the island forecast! ☀️
class ACUIWeatherWidget extends StatelessWidget {
  const ACUIWeatherWidget({
    required this.condition,
    required this.temperature,
    this.location,
    this.showDetails = true,
    this.backgroundColor,
    super.key,
  });

  final WeatherCondition condition;
  final int temperature;
  final String? location;
  final bool showDetails;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.md),
      decoration: BoxDecoration(
        color: backgroundColor ?? _getWeatherColor(theme),
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Weather icon
          Text(_getWeatherEmoji(), style: const TextStyle(fontSize: 64)),
          const SizedBox(height: ACUISpacing.sm),
          // Temperature
          Text(
            '$temperature°C',
            style: ACUITextStyles.headlineLarge.copyWith(
              color: theme.surfaceColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          // Condition name
          Text(
            _getConditionName(),
            style: ACUITextStyles.bodyLarge.copyWith(
              color: theme.surfaceColor.withOpacity(0.9),
            ),
          ),
          if (showDetails && location != null) ...[
            const SizedBox(height: ACUISpacing.xs),
            Text(
              location!,
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.surfaceColor.withOpacity(0.8),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _getWeatherEmoji() {
    switch (condition) {
      case WeatherCondition.sunny:
        return '☀️';
      case WeatherCondition.cloudy:
        return '☁️';
      case WeatherCondition.rainy:
        return '🌧️';
      case WeatherCondition.snowy:
        return '❄️';
      case WeatherCondition.clear:
        return '🌙';
    }
  }

  String _getConditionName() {
    switch (condition) {
      case WeatherCondition.sunny:
        return 'Sunny';
      case WeatherCondition.cloudy:
        return 'Cloudy';
      case WeatherCondition.rainy:
        return 'Rainy';
      case WeatherCondition.snowy:
        return 'Snowy';
      case WeatherCondition.clear:
        return 'Clear Night';
    }
  }

  Color _getWeatherColor(ACUIThemeData theme) {
    switch (condition) {
      case WeatherCondition.sunny:
        return const Color(0xFFFFB347); // Sunset orange
      case WeatherCondition.cloudy:
        return const Color(0xFF87CEEB); // Sky blue
      case WeatherCondition.rainy:
        return const Color(0xFF6495ED); // Cornflower blue
      case WeatherCondition.snowy:
        return const Color(0xFFB0E0E6); // Powder blue
      case WeatherCondition.clear:
        return const Color(0xFF4B0082); // Indigo
    }
  }
}
