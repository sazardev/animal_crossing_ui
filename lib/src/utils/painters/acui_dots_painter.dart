import 'package:flutter/widgets.dart';

class ACUIDotsPainter extends CustomPainter {
  const ACUIDotsPainter({
    this.backgroundColor = const Color(0xFFF7F3DF),
    this.primaryDotColor = const Color(0x2EC4B89E),
    this.secondaryDotColor = const Color(0x1AC4B89E),
    this.primaryRadius = 1.4,
    this.secondaryRadius = 1.0,
    this.primaryGrid = 28.0,
    this.secondaryGrid = 14.0,
  });

  final Color backgroundColor;
  final Color primaryDotColor;
  final Color secondaryDotColor;
  final double primaryRadius;
  final double secondaryRadius;
  final double primaryGrid;
  final double secondaryGrid;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = backgroundColor);

    final secondaryPaint = Paint()..color = secondaryDotColor;
    final secondaryOffset = secondaryGrid / 2;
    for (
      var y = secondaryOffset;
      y < size.height + secondaryGrid;
      y += secondaryGrid
    ) {
      for (
        var x = secondaryOffset;
        x < size.width + secondaryGrid;
        x += secondaryGrid
      ) {
        canvas.drawCircle(Offset(x, y), secondaryRadius, secondaryPaint);
      }
    }

    final primaryPaint = Paint()..color = primaryDotColor;
    final primaryOffset = primaryGrid / 2;
    for (
      var y = primaryOffset;
      y < size.height + primaryGrid;
      y += primaryGrid
    ) {
      for (
        var x = primaryOffset;
        x < size.width + primaryGrid;
        x += primaryGrid
      ) {
        canvas.drawCircle(Offset(x, y), primaryRadius, primaryPaint);
      }
    }
  }

  @override
  bool shouldRepaint(ACUIDotsPainter oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.primaryDotColor != primaryDotColor ||
        oldDelegate.secondaryDotColor != secondaryDotColor ||
        oldDelegate.primaryRadius != primaryRadius ||
        oldDelegate.secondaryRadius != secondaryRadius ||
        oldDelegate.primaryGrid != primaryGrid ||
        oldDelegate.secondaryGrid != secondaryGrid;
  }
}

/// Checks whether [color] is light enough to require dark foreground content.
