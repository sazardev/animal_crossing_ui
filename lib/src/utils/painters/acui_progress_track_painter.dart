import 'package:flutter/widgets.dart';

import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';

class ACUIProgressTrackPainter extends CustomPainter {
  const ACUIProgressTrackPainter({
    this.trackColor = ACUIColors.background,
    this.borderColor = ACUIReferenceColors.progressTrackBorder,
    this.dotColor = ACUIReferenceColors.progressTrackDot,
  });

  final Color trackColor;
  final Color borderColor;
  final Color dotColor;

  @override
  void paint(Canvas canvas, Size size) {
    const inset = 1.0;
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(inset, inset, size.width - 2, size.height - 2),
      Radius.circular(size.height / 2),
    );
    canvas.clipRRect(rrect);
    canvas.drawRect(Offset.zero & size, Paint()..color = trackColor);
    final dotPaint = Paint()..color = dotColor;
    const grid = 14.0;
    for (var y = 7.0; y < size.height + grid; y += grid) {
      for (var x = 7.0; x < size.width + grid; x += grid) {
        canvas.drawCircle(Offset(x, y), 1.5, dotPaint);
      }
    }
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
  }

  @override
  bool shouldRepaint(ACUIProgressTrackPainter oldDelegate) {
    return oldDelegate.trackColor != trackColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.dotColor != dotColor;
  }
}
