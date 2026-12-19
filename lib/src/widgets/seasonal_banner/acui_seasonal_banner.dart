import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/acui_color_utils.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// Season types for the banner.
enum Season { spring, summer, autumn, winter }

/// A seasonal banner widget with Animal Crossing style: flat tinted card,
/// painted seasonal motif (no emoji/icon fonts), season title and optional
/// message with contrast-aware text.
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

  ACUIIslandColor get _tone => switch (season) {
    Season.spring => ACUIIslandColor.appPink,
    Season.summer => ACUIIslandColor.appTeal,
    Season.autumn => ACUIIslandColor.appOrange,
    Season.winter => ACUIIslandColor.appBlue,
  };

  String get _seasonName => switch (season) {
    Season.spring => 'Spring',
    Season.summer => 'Summer',
    Season.autumn => 'Autumn',
    Season.winter => 'Winter',
  };

  @override
  Widget build(BuildContext context) {
    final isMobile = ACUIResponsive.isMobile(context);
    final iconSize = ACUIResponsive.value<double>(
      context: context,
      mobile: 34.0,
      tablet: 40.0,
      desktop: 44.0,
    );
    final background = _tone.solid;
    final foreground = acuiForegroundOn(
      background,
      light: _tone.onSolid,
    );

    return Semantics(
      container: true,
      label: [_seasonName, ?message].join('. '),
      child: ExcludeSemantics(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(
            isMobile ? ACUISpacing.md : ACUISpacing.lg,
          ),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          ),
          child: Row(
            children: [
              if (showIcon) ...[
                CustomPaint(
                  size: Size.square(iconSize),
                  painter: _SeasonMotifPainter(
                    season: season,
                    color: foreground,
                  ),
                ),
                SizedBox(width: isMobile ? ACUISpacing.sm : ACUISpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _seasonName,
                      style:
                          (isMobile
                                  ? ACUITextStyles.headlineSmall
                                  : ACUITextStyles.headlineMedium)
                              .copyWith(
                                color: foreground,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    if (message != null) ...[
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        message!,
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: foreground.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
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

class _SeasonMotifPainter extends CustomPainter {
  const _SeasonMotifPainter({required this.season, required this.color});

  final Season season;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * 0.5;

    switch (season) {
      case Season.spring:
        for (var i = 0; i < 5; i++) {
          final angle = -math.pi / 2 + i * (2 * math.pi / 5);
          final petal =
              center + Offset(math.cos(angle), math.sin(angle)) * r * 0.42;
          canvas.drawCircle(petal, r * 0.26, fill);
        }
        canvas.drawCircle(
          center,
          r * 0.2,
          Paint()..color = color.withValues(alpha: 0.45),
        );
      case Season.summer:
        canvas.drawCircle(center, r * 0.32, fill);
        for (var i = 0; i < 8; i++) {
          final angle = i * (math.pi / 4);
          final dir = Offset(math.cos(angle), math.sin(angle));
          canvas.drawLine(
            center + dir * r * 0.52,
            center + dir * r * 0.82,
            stroke,
          );
        }
      case Season.autumn:
        final leaf = Path()
          ..moveTo(center.dx, center.dy - r * 0.72)
          ..quadraticBezierTo(
            center.dx + r * 0.78,
            center.dy - r * 0.2,
            center.dx + r * 0.2,
            center.dy + r * 0.42,
          )
          ..quadraticBezierTo(
            center.dx - r * 0.35,
            center.dy + r * 0.72,
            center.dx - r * 0.62,
            center.dy + r * 0.12,
          )
          ..quadraticBezierTo(
            center.dx - r * 0.65,
            center.dy - r * 0.5,
            center.dx,
            center.dy - r * 0.72,
          )
          ..close();
        canvas.drawPath(leaf, fill);
        canvas.drawLine(
          center + Offset(r * 0.05, r * 0.05),
          center + Offset(r * 0.55, r * 0.7),
          Paint()
            ..color = color.withValues(alpha: 0.5)
            ..strokeWidth = 2
            ..strokeCap = StrokeCap.round,
        );
      case Season.winter:
        for (var i = 0; i < 3; i++) {
          final angle = i * math.pi / 3;
          final dir = Offset(math.cos(angle), math.sin(angle));
          canvas.drawLine(
            center - dir * r * 0.78,
            center + dir * r * 0.78,
            stroke,
          );
        }
        for (var i = 0; i < 6; i++) {
          final angle = i * math.pi / 3;
          final dir = Offset(math.cos(angle), math.sin(angle));
          final tip = center + dir * r * 0.55;
          final side = Offset(-dir.dy, dir.dx);
          canvas.drawLine(tip, tip - dir * r * 0.24 + side * r * 0.18, stroke);
          canvas.drawLine(tip, tip - dir * r * 0.24 - side * r * 0.18, stroke);
        }
    }
  }

  @override
  bool shouldRepaint(_SeasonMotifPainter oldDelegate) =>
      oldDelegate.season != season || oldDelegate.color != color;
}
