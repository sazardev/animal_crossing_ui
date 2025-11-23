import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// Loading animation styles inspired by Animal Crossing! 🎮
enum ACUILoadingStyle {
  /// Classic spinning arc
  spinner,

  /// Three dots bouncing (thinking animation)
  dots,

  /// Typing text animation
  typing,

  /// Letters falling like leaves
  fallingLetters,

  /// Pulsing leaf icon
  leaf,

  /// Bouncing bells (currency)
  bells,
}

/// A loading widget with multiple Animal Crossing-inspired styles! ✨
/// Choose from spinners, dots, typing animations, and more!
class ACUILoadingSpinner extends StatefulWidget {
  const ACUILoadingSpinner({
    this.style = ACUILoadingStyle.spinner,
    this.size = 40.0,
    this.color,
    this.text,
    this.strokeWidth = 4.0,
    super.key,
  });

  final ACUILoadingStyle style;
  final double size;
  final Color? color;
  final String? text;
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
      duration: _getDurationForStyle(widget.style),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Duration _getDurationForStyle(ACUILoadingStyle style) {
    switch (style) {
      case ACUILoadingStyle.spinner:
        return const Duration(milliseconds: 1200);
      case ACUILoadingStyle.dots:
        return const Duration(milliseconds: 1400);
      case ACUILoadingStyle.typing:
        return const Duration(milliseconds: 2000);
      case ACUILoadingStyle.fallingLetters:
        return const Duration(milliseconds: 2500);
      case ACUILoadingStyle.leaf:
        return const Duration(milliseconds: 1000);
      case ACUILoadingStyle.bells:
        return const Duration(milliseconds: 1600);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final color = widget.color ?? theme.primaryColor;

    switch (widget.style) {
      case ACUILoadingStyle.spinner:
        return _buildSpinner(color);
      case ACUILoadingStyle.dots:
        return _buildDots(color);
      case ACUILoadingStyle.typing:
        return _buildTyping(color);
      case ACUILoadingStyle.fallingLetters:
        return _buildFallingLetters(color);
      case ACUILoadingStyle.leaf:
        return _buildLeaf(color);
      case ACUILoadingStyle.bells:
        return _buildBells(color);
    }
  }

  Widget _buildSpinner(Color color) {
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

  Widget _buildDots(Color color) {
    return SizedBox(
      height: widget.size / 2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final delay = index * 0.2;
              final progress = (_controller.value + delay) % 1.0;
              final offset = math.sin(progress * math.pi * 2) * widget.size / 4;

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.size / 8),
                child: Transform.translate(
                  offset: Offset(0, -offset.abs()),
                  child: Container(
                    width: widget.size / 4,
                    height: widget.size / 4,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildTyping(Color color) {
    final text = widget.text ?? 'Loading...';
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final visibleLength = (text.length * _controller.value).floor();
        final displayText = text.substring(0, visibleLength);
        final showCursor = (_controller.value * 10).floor() % 2 == 0;

        return Text(
          '$displayText${showCursor ? '|' : ''}',
          style: ACUITextStyles.bodyLarge.copyWith(color: color),
        );
      },
    );
  }

  Widget _buildFallingLetters(Color color) {
    final text = widget.text ?? 'Loading';
    return SizedBox(
      height: widget.size * 1.5,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(text.length, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final delay = index * 0.1;
              final progress = (_controller.value + delay) % 1.0;
              final yOffset = math.sin(progress * math.pi) * widget.size;
              final opacity = 1.0 - (progress * 0.5);

              return Transform.translate(
                offset: Offset(0, yOffset),
                child: Opacity(
                  opacity: opacity.clamp(0.3, 1.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      text[index],
                      style: ACUITextStyles.headlineMedium.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildLeaf(Color color) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 1.0 + (math.sin(_controller.value * math.pi * 2) * 0.2);
        final rotation = math.sin(_controller.value * math.pi * 2) * 0.1;

        return Transform.scale(
          scale: scale,
          child: Transform.rotate(
            angle: rotation,
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: CustomPaint(painter: _LeafPainter(color: color)),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBells(Color color) {
    return SizedBox(
      height: widget.size * 1.2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final delay = index * 0.15;
              final progress = (_controller.value + delay) % 1.0;
              final bounce =
                  (math.sin(progress * math.pi * 2) * widget.size / 3).abs();

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.size / 12),
                child: Transform.translate(
                  offset: Offset(0, -bounce),
                  child: CustomPaint(
                    size: Size(widget.size / 2.5, widget.size / 2.5),
                    painter: _BellPainter(color: color),
                  ),
                ),
              );
            },
          );
        }),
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

class _LeafPainter extends CustomPainter {
  _LeafPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);

    // Draw a leaf shape
    path.moveTo(center.dx, size.height * 0.1);
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.3,
      center.dx,
      size.height * 0.9,
    );
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.3,
      center.dx,
      size.height * 0.1,
    );

    canvas.drawPath(path, paint);

    // Draw leaf vein
    final veinPaint = Paint()
      ..color = color.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(center.dx, size.height * 0.15),
      Offset(center.dx, size.height * 0.85),
      veinPaint,
    );
  }

  @override
  bool shouldRepaint(_LeafPainter oldDelegate) => false;
}

class _BellPainter extends CustomPainter {
  _BellPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw bell body (rounded rectangle)
    final bellRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.2,
        size.height * 0.1,
        size.width * 0.6,
        size.height * 0.6,
      ),
      Radius.circular(size.width * 0.15),
    );
    canvas.drawRRect(bellRect, paint);

    // Draw bell bottom (small rectangle)
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.35,
        size.height * 0.65,
        size.width * 0.3,
        size.height * 0.15,
      ),
      paint,
    );

    // Draw shine effect
    final shinePaint = Paint()
      ..color = color.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.6, size.height * 0.3),
      size.width * 0.1,
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(_BellPainter oldDelegate) => false;
}
