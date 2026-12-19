import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/acui_color_utils.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// Weather condition types.
enum WeatherCondition { sunny, cloudy, rainy, snowy, clear }

/// A flat Animal Crossing style weather card with a custom-painted condition
/// glyph (no emoji/icon fonts), temperature, condition name and optional
/// location.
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

  Color get _conditionColor => switch (condition) {
    WeatherCondition.sunny => ACUIIslandColor.appYellow.solid,
    WeatherCondition.cloudy => ACUIReferenceColors.weatherCloudy,
    WeatherCondition.rainy => ACUIReferenceColors.weatherRainy,
    WeatherCondition.snowy => ACUIReferenceColors.weatherSnowy,
    WeatherCondition.clear => ACUIReferenceColors.weatherClear,
  };

  String get _conditionName => switch (condition) {
    WeatherCondition.sunny => 'Sunny',
    WeatherCondition.cloudy => 'Cloudy',
    WeatherCondition.rainy => 'Rainy',
    WeatherCondition.snowy => 'Snowy',
    WeatherCondition.clear => 'Clear Night',
  };

  @override
  Widget build(BuildContext context) {
    final isMobile = ACUIResponsive.isMobile(context);
    final iconSize = ACUIResponsive.value<double>(
      context: context,
      mobile: 44.0,
      tablet: 52.0,
      desktop: 60.0,
    );
    final background = backgroundColor ?? _conditionColor;
    final foreground = acuiForegroundOn(
      background,
      light: ACUIReferenceColors.white,
    );
    final label = [
      _conditionName,
      '$temperature degrees Celsius',
      if (showDetails && location != null) location!,
    ].join(', ');

    return Semantics(
      container: true,
      label: label,
      child: ExcludeSemantics(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: ACUIResponsive.value<double>(
              context: context,
              mobile: double.infinity,
              tablet: 300.0,
              desktop: 350.0,
            ),
          ),
          padding: EdgeInsets.all(
            isMobile ? ACUISpacing.md : ACUISpacing.lg,
          ),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomPaint(
                size: Size.square(iconSize),
                painter: _WeatherGlyphPainter(
                  condition: condition,
                  color: foreground,
                ),
              ),
              SizedBox(height: isMobile ? ACUISpacing.xs : ACUISpacing.sm),
              Text(
                '$temperature°C',
                style:
                    (isMobile
                            ? ACUITextStyles.headlineMedium
                            : ACUITextStyles.headlineLarge)
                        .copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w700,
                        ),
              ),
              Text(
                _conditionName,
                style: ACUITextStyles.bodyLarge.copyWith(color: foreground),
              ),
              if (showDetails && location != null) ...[
                const SizedBox(height: ACUISpacing.xs),
                Text(
                  location!,
                  style: ACUITextStyles.bodySmall.copyWith(
                    color: foreground.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _WeatherGlyphPainter extends CustomPainter {
  const _WeatherGlyphPainter({required this.condition, required this.color});

  final WeatherCondition condition;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);

    switch (condition) {
      case WeatherCondition.sunny:
        canvas.drawCircle(center, w * 0.18, fill);
        for (var i = 0; i < 8; i++) {
          final angle = i * math.pi / 4;
          final dir = Offset(math.cos(angle), math.sin(angle));
          canvas.drawLine(
            center + dir * w * 0.28,
            center + dir * w * 0.42,
            stroke,
          );
        }
      case WeatherCondition.cloudy:
        _drawCloud(canvas, size, fill, topOffset: 0.06);
      case WeatherCondition.rainy:
        _drawCloud(canvas, size, fill, topOffset: -0.05);
        for (var i = 0; i < 3; i++) {
          final x = w * (0.32 + i * 0.18);
          canvas.drawLine(
            Offset(x, h * 0.7),
            Offset(x - w * 0.05, h * 0.86),
            stroke,
          );
        }
      case WeatherCondition.snowy:
        _drawCloud(canvas, size, fill, topOffset: -0.05);
        for (var i = 0; i < 3; i++) {
          final x = w * (0.32 + i * 0.18);
          canvas.drawCircle(Offset(x, h * 0.79), w * 0.035, fill);
        }
      case WeatherCondition.clear:
        final moon = Path.combine(
          PathOperation.difference,
          Path()..addOval(Rect.fromCircle(center: center, radius: w * 0.34)),
          Path()..addOval(
            Rect.fromCircle(
              center: center + Offset(w * 0.15, -h * 0.06),
              radius: w * 0.3,
            ),
          ),
        );
        canvas.drawPath(moon, fill);
    }
  }

  void _drawCloud(
    Canvas canvas,
    Size size,
    Paint paint, {
    double topOffset = 0,
  }) {
    final w = size.width;
    final h = size.height;
    final baseY = h * (0.56 + topOffset);
    canvas.drawCircle(Offset(w * 0.34, baseY), w * 0.17, paint);
    canvas.drawCircle(Offset(w * 0.52, baseY - h * 0.07), w * 0.22, paint);
    canvas.drawCircle(Offset(w * 0.69, baseY + h * 0.01), w * 0.15, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, baseY, w * 0.62, h * 0.18),
        Radius.circular(w * 0.09),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_WeatherGlyphPainter oldDelegate) =>
      oldDelegate.condition != condition || oldDelegate.color != color;
}
