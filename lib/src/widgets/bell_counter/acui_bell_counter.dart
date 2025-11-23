import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_spacing.dart';
import '../../utils/acui_border_radius.dart';

/// A bell counter widget with Animal Crossing style - animated currency display! 💰
/// Shows bells (the in-game currency) with a cute bell icon.
class ACUIBellCounter extends StatefulWidget {
  const ACUIBellCounter({
    required this.amount,
    this.animated = true,
    this.showIcon = true,
    this.duration = const Duration(milliseconds: 1000),
    this.color,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(ACUISpacing.md),
    super.key,
  });

  final int amount;
  final bool animated;
  final bool showIcon;
  final Duration duration;
  final Color? color;
  final Color? backgroundColor;
  final EdgeInsets padding;

  @override
  State<ACUIBellCounter> createState() => _ACUIBellCounterState();
}

class _ACUIBellCounterState extends State<ACUIBellCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  int _previousAmount = 0;

  @override
  void initState() {
    super.initState();
    _previousAmount = widget.animated ? 0 : widget.amount;
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation = Tween<double>(
      begin: 0,
      end: widget.amount.toDouble(),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    if (widget.animated) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(ACUIBellCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.amount != widget.amount && widget.animated) {
      _previousAmount = oldWidget.amount;
      _animation =
          Tween<double>(
            begin: _previousAmount.toDouble(),
            end: widget.amount.toDouble(),
          ).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
          );
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatBells(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = widget.color ?? theme.warningColor;
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.surfaceColor.withOpacity(0.5);

    return Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showIcon) ...[
            CustomPaint(
              size: const Size(24, 24),
              painter: _BellIconPainter(color: effectiveColor),
            ),
            const SizedBox(width: ACUISpacing.sm),
          ],
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              final currentValue = widget.animated
                  ? _animation.value.round()
                  : widget.amount;
              return Text(
                _formatBells(currentValue),
                style: ACUITextStyles.headlineMedium.copyWith(
                  color: effectiveColor,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BellIconPainter extends CustomPainter {
  _BellIconPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw bell body
    final bellRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.25,
        size.height * 0.15,
        size.width * 0.5,
        size.height * 0.5,
      ),
      Radius.circular(size.width * 0.15),
    );
    canvas.drawRRect(bellRect, paint);

    // Draw bell bottom
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.35,
        size.height * 0.6,
        size.width * 0.3,
        size.height * 0.15,
      ),
      paint,
    );

    // Draw bell clapper
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.75),
      size.width * 0.08,
      paint,
    );

    // Draw shine
    final shinePaint = Paint()
      ..color = color.withOpacity(0.4)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.3),
      size.width * 0.12,
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(_BellIconPainter oldDelegate) => false;
}
