part of '../acui_progress_indicator.dart';

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
    required this.animation,
  }) : super(repaint: animation);

  final double? progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;
  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    if (radius <= 0) return;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    final light = acuiLighten(color, 0.25);
    final dark = acuiDarken(color, 0.12);
    final progressPaint = Paint()
      ..shader = SweepGradient(
        colors: [light, color, dark, light],
        stops: const [0.0, 0.45, 0.8, 1.0],
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    if (progress != null) {
      if (progress! > 0) {
        canvas.drawArc(
          rect,
          -math.pi / 2,
          2 * math.pi * progress!,
          false,
          progressPaint,
        );
      }
    } else {
      final rotation = animation.value * 2 * math.pi;
      canvas.drawArc(
        rect,
        rotation - math.pi / 2,
        math.pi * 1.35,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
