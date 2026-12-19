import 'package:flutter/widgets.dart';

import '../../theme/acui_reference_tokens.dart';

// 32px circular icon chip with a hand-drawn glyph for each notification tone.
class _NoticeGlyphPainter extends CustomPainter {
  const _NoticeGlyphPainter({required this.tone, required this.color});

  final ACUINoticeTone tone;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final w = size.width;
    final h = size.height;
    switch (tone) {
      case ACUINoticeTone.success:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.2, h * 0.53)
            ..lineTo(w * 0.43, h * 0.76)
            ..lineTo(w * 0.82, h * 0.28),
          paint,
        );
      case ACUINoticeTone.info:
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.25),
          1.4,
          Paint()..color = color,
        );
        canvas.drawLine(
          Offset(w * 0.5, h * 0.44),
          Offset(w * 0.5, h * 0.8),
          paint,
        );
      case ACUINoticeTone.warning:
        canvas.drawLine(
          Offset(w * 0.5, h * 0.2),
          Offset(w * 0.5, h * 0.58),
          paint,
        );
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.8),
          1.4,
          Paint()..color = color,
        );
      case ACUINoticeTone.error:
        canvas.drawLine(
          Offset(w * 0.26, h * 0.26),
          Offset(w * 0.74, h * 0.74),
          paint,
        );
        canvas.drawLine(
          Offset(w * 0.74, h * 0.26),
          Offset(w * 0.26, h * 0.74),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(_NoticeGlyphPainter oldDelegate) {
    return oldDelegate.tone != tone || oldDelegate.color != color;
  }
}

/// 32px circular icon chip with a glyph for each [ACUINoticeTone].
class ACUINoticeIcon extends StatelessWidget {
  const ACUINoticeIcon({required this.tone, this.child, super.key});

  final ACUINoticeTone tone;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = acuiNoticeColors(tone);
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.iconBackground,
        shape: BoxShape.circle,
      ),
      child:
          child ??
          CustomPaint(
            size: const Size(18, 18),
            painter: _NoticeGlyphPainter(tone: tone, color: colors.iconColor),
          ),
    );
  }
}
