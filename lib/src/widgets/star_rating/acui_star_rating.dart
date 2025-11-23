import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A star rating widget with Animal Crossing style - island ratings! ⭐
class ACUIStarRating extends StatelessWidget {
  const ACUIStarRating({
    required this.rating,
    this.maxStars = 5,
    this.starSize = 24.0,
    this.allowHalfStars = false,
    this.onRatingChanged,
    this.activeColor,
    this.inactiveColor,
    super.key,
  });

  final double rating;
  final int maxStars;
  final double starSize;
  final bool allowHalfStars;
  final ValueChanged<double>? onRatingChanged;
  final Color? activeColor;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.warningColor;
    final effectiveInactiveColor =
        inactiveColor ?? theme.textSecondaryColor.withOpacity(0.3);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxStars, (index) {
        final starValue = index + 1;
        final isFilled = rating >= starValue;
        final isHalfFilled =
            allowHalfStars && rating >= starValue - 0.5 && rating < starValue;

        return GestureDetector(
          onTap: onRatingChanged != null
              ? () => onRatingChanged!(starValue.toDouble())
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: CustomPaint(
              size: Size(starSize, starSize),
              painter: _StarPainter(
                fillPercentage: isFilled
                    ? 1.0
                    : isHalfFilled
                    ? 0.5
                    : 0.0,
                activeColor: effectiveActiveColor,
                inactiveColor: effectiveInactiveColor,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _StarPainter extends CustomPainter {
  _StarPainter({
    required this.fillPercentage,
    required this.activeColor,
    required this.inactiveColor,
  });

  final double fillPercentage;
  final Color activeColor;
  final Color inactiveColor;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _createStarPath(size);

    // Draw inactive star
    final inactivePaint = Paint()
      ..color = inactiveColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, inactivePaint);

    // Draw active star (clipped)
    if (fillPercentage > 0) {
      canvas.save();
      canvas.clipRect(
        Rect.fromLTWH(0, 0, size.width * fillPercentage, size.height),
      );
      final activePaint = Paint()
        ..color = activeColor
        ..style = PaintingStyle.fill;
      canvas.drawPath(path, activePaint);
      canvas.restore();
    }
  }

  Path _createStarPath(Size size) {
    final path = Path();
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.4;

    for (var i = 0; i < 10; i++) {
      final angle = (i * 36 - 90) * math.pi / 180;
      final radius = i.isEven ? outerRadius : innerRadius;
      final x = centerX + radius * math.cos(angle);
      final y = centerY + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) =>
      oldDelegate.fillPercentage != fillPercentage;
}
