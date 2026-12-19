part of '../acui_star_rating.dart';

class _IslandStarPainter extends CustomPainter {
  const _IslandStarPainter({
    required this.fill,
    required this.activeColor,
    required this.inactiveColor,
    required this.showFace,
  });

  final double fill;
  final Color activeColor;
  final Color inactiveColor;
  final bool showFace;

  Path _starPath(Size size) {
    final path = Path();
    final cx = size.width / 2;
    final cy = size.height * 0.52;
    final outer = size.width * 0.43;
    final inner = outer * 0.48;
    for (var i = 0; i < 10; i++) {
      final angle = (i * 36 - 90) * math.pi / 180;
      final radius = i.isEven ? outer : inner;
      final x = cx + radius * math.cos(angle);
      final y = cy + radius * math.sin(angle);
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
  void paint(Canvas canvas, Size size) {
    final path = _starPath(size);
    final active = fill > 0;

    if (active) {
      canvas.save();
      if (fill < 1) {
        canvas.clipRect(Rect.fromLTWH(0, 0, size.width * fill, size.height));
      }
      canvas.drawPath(path, Paint()..color = activeColor);
      canvas.restore();
    }

    final strokeColor = active
        ? Color.lerp(activeColor, const Color(0xFF000000), 0.16)!
        : inactiveColor;
    final strokePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.085
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, strokePaint);

    if (showFace && fill >= 1) {
      final dotPaint = Paint()..color = ACUIColors.textBody;
      final eyeY = size.height * 0.5;
      final eyeR = size.width * 0.032;
      canvas.drawCircle(Offset(size.width * 0.43, eyeY), eyeR, dotPaint);
      canvas.drawCircle(Offset(size.width * 0.57, eyeY), eyeR, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_IslandStarPainter oldDelegate) {
    return oldDelegate.fill != fill ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor ||
        oldDelegate.showFace != showFace;
  }
}
