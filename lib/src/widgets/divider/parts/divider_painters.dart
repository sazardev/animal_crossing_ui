part of '../acui_divider.dart';

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({
    required this.color,
    required this.thickness,
    required this.dash,
    required this.gap,
  });

  final Color color;
  final double thickness;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.butt;
    final y = size.height / 2;
    if (dash.isInfinite || gap == 0) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
      return;
    }
    var x = 0.0;
    while (x < size.width) {
      final end = (x + dash).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, y), Offset(end, y), paint);
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.dash != dash ||
        oldDelegate.gap != gap;
  }
}

enum _WaveShape { sine, squiggle }

class _WaveLinePainter extends CustomPainter {
  const _WaveLinePainter({
    required this.color,
    required this.thickness,
    required this.period,
    required this.amplitude,
    required this.wave,
  });

  final Color color;
  final double thickness;
  final double period;
  final double amplitude;
  final _WaveShape wave;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final midY = size.height / 2;
    final amp = amplitude.clamp(0.0, size.height / 2);
    final path = Path();
    var x = 0.0;
    var first = true;
    while (x < size.width + period) {
      if (first) {
        path.moveTo(x, midY);
        first = false;
      }
      if (wave == _WaveShape.sine) {
        path.cubicTo(
          x + period * 0.25,
          midY - amp * 2,
          x + period * 0.25,
          midY - amp * 2,
          x + period * 0.5,
          midY,
        );
        path.cubicTo(
          x + period * 0.75,
          midY + amp * 2,
          x + period * 0.75,
          midY + amp * 2,
          x + period,
          midY,
        );
      } else {
        path.cubicTo(
          x + period * 0.25,
          midY,
          x + period * 0.25,
          midY + amp * 2,
          x + period * 0.5,
          midY + amp * 2,
        );
        path.cubicTo(
          x + period * 0.75,
          midY + amp * 2,
          x + period * 0.75,
          midY,
          x + period,
          midY,
        );
      }
      x += period;
    }
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_WaveLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.period != period ||
        oldDelegate.amplitude != amplitude ||
        oldDelegate.wave != wave;
  }
}
