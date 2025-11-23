import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A circular progress indicator with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUIProgressIndicator extends StatefulWidget {
  const ACUIProgressIndicator({
    this.value,
    this.color,
    this.backgroundColor,
    this.strokeWidth = 4.0,
    this.size = 40.0,
    super.key,
  });

  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final double size;

  @override
  State<ACUIProgressIndicator> createState() => _ACUIProgressIndicatorState();
}

class _ACUIProgressIndicatorState extends State<ACUIProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(ACUIProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = widget.color ?? theme.primaryColor;
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.borderColor.withOpacity(0.3);

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: CustomPaint(
        painter: _CircularProgressPainter(
          progress: widget.value,
          color: effectiveColor,
          backgroundColor: effectiveBackgroundColor,
          strokeWidth: widget.strokeWidth,
          animation: _controller,
        ),
      ),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  _CircularProgressPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
    required this.animation,
  }) : super(repaint: animation);

  final double? progress;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;
  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = progress != null
        ? 2 * math.pi * progress!
        : 2 * math.pi * 0.75;

    final startAngle = progress != null
        ? -math.pi / 2
        : -math.pi / 2 + (2 * math.pi * animation.value);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
