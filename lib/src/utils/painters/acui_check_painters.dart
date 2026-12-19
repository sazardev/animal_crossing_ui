import 'package:flutter/widgets.dart';

void paintIslandCheck(
  Canvas canvas,
  Rect box,
  Color color, {
  double progress = 1.0,
  double strokeWidth = 3.0,
}) {
  if (progress <= 0) return;
  final path = Path()
    ..moveTo(
      box.left + box.width * (2 / 15),
      box.top + box.height * (8.364 / 14),
    )
    ..lineTo(
      box.left + box.width * (6.231 / 15),
      box.top + box.height * (12 / 14),
    )
    ..lineTo(box.left + box.width * (13 / 15), box.top + box.height * (2 / 14));
  final paint = Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = strokeWidth
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  for (final metric in path.computeMetrics()) {
    canvas.drawPath(
      metric.extractPath(0, metric.length * progress.clamp(0, 1)),
      paint,
    );
  }
}

/// Paints a small downward caret (used by dropdowns/collapse headers).

class ACUISplashPainter extends CustomPainter {
  const ACUISplashPainter({required this.color, required this.progress});

  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final center = Offset(size.width / 2, size.height / 2);
    final scale = size.width / 22.0;

    // Center fill (the box itself gets painted on top).
    final fillT = (progress / 0.4).clamp(0.0, 1.0);
    canvas.drawCircle(
      center,
      size.width / 2,
      Paint()..color = color.withValues(alpha: fillT),
    );

    // Six dots fly outwards and fade.
    final travel = progress <= 0.4
        ? 18.0 * (progress / 0.4)
        : 18.0 + 18.0 * ((progress - 0.4) / 0.6);
    final radius = progress <= 0.4 ? 8.0 : 8.0 - 4.0 * ((progress - 0.4) / 0.6);
    final alpha = progress <= 0.4 ? 1.0 : 1.0 - ((progress - 0.4) / 0.6);
    const directions = <Offset>[
      Offset(0, -1),
      Offset(0.866, -0.5),
      Offset(0.866, 0.5),
      Offset(0, 1),
      Offset(-0.866, 0.5),
      Offset(-0.866, -0.5),
    ];
    final dotPaint = Paint()
      ..color = color.withValues(alpha: alpha.clamp(0, 1));
    for (final dir in directions) {
      final pos = center + Offset(dir.dx, dir.dy) * travel * scale;
      canvas.drawCircle(pos, radius * scale, dotPaint);
    }
  }

  @override
  bool shouldRepaint(ACUISplashPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.progress != progress;
  }
}

/// Paints the animated checkmark for Checkbox / Radio using the reference
/// `(2,8.36) -> (6.23,12) -> (13,2)` path.
class ACUICheckPainter extends CustomPainter {
  const ACUICheckPainter({
    required this.color,
    required this.progress,
    required this.strokeWidth,
  });

  final Color color;
  final double progress;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Rect.fromLTWH(
      size.width * 0.2,
      size.height * 0.2,
      size.width * 0.6,
      size.height * 0.6,
    );
    paintIslandCheck(
      canvas,
      box,
      color,
      progress: progress,
      strokeWidth: strokeWidth,
    );
  }

  @override
  bool shouldRepaint(ACUICheckPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// Paints the dotted texture used inside the outlined Progress track.
