import 'dart:math' as math;

import 'package:flutter/widgets.dart';

class ACUICaretPainter extends CustomPainter {
  const ACUICaretPainter({
    required this.color,
    this.strokeWidth = 2.4,
    this.progress = 0.0,
  });

  final Color color;
  final double strokeWidth;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.18, h * 0.34)
      ..lineTo(w * 0.5, h * 0.66)
      ..lineTo(w * 0.82, h * 0.34);
    canvas.save();
    canvas.translate(w / 2, h / 2);
    canvas.rotate(math.pi * progress);
    canvas.translate(-w / 2, -h / 2);
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(ACUICaretPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.progress != progress;
  }
}

/// Paints the six-dot "splash" burst played when a Checkbox or Radio is
/// selected. [progress] runs from 0 to 1 over ~600ms.
