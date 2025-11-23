import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A loading spinner widget with Animal Crossing style - cute and bouncy.
/// Does not use Material or Cupertino dependencies.
class ACUILoadingSpinner extends StatefulWidget {
  const ACUILoadingSpinner({
    this.size = 40.0,
    this.color,
    this.strokeWidth = 4.0,
    super.key,
  });

  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  State<ACUILoadingSpinner> createState() => _ACUILoadingSpinnerState();
}

class _ACUILoadingSpinnerState extends State<ACUILoadingSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final color = widget.color ?? theme.primaryColor;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _LoadingSpinnerPainter(
              progress: _controller.value,
              color: color,
              strokeWidth: widget.strokeWidth,
            ),
          );
        },
      ),
    );
  }
}

class _LoadingSpinnerPainter extends CustomPainter {
  _LoadingSpinnerPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw rotating arc
    final startAngle = progress * 2 * math.pi;
    const sweepAngle = math.pi * 1.5;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_LoadingSpinnerPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
