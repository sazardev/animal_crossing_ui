import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A linear progress indicator with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUILinearProgress extends StatelessWidget {
  const ACUILinearProgress({
    this.value,
    this.color,
    this.backgroundColor,
    this.height = 8.0,
    super.key,
  });

  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = color ?? theme.primaryColor;
    final effectiveBackgroundColor =
        backgroundColor ?? theme.borderColor.withOpacity(0.3);

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              color: effectiveBackgroundColor,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
          // Progress
          if (value != null)
            FractionallySizedBox(
              widthFactor: value!.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: effectiveColor,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
            )
          else
            _IndeterminateProgress(color: effectiveColor, height: height),
        ],
      ),
    );
  }
}

class _IndeterminateProgress extends StatefulWidget {
  const _IndeterminateProgress({required this.color, required this.height});

  final Color color;
  final double height;

  @override
  State<_IndeterminateProgress> createState() => _IndeterminateProgressState();
}

class _IndeterminateProgressState extends State<_IndeterminateProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return FractionallySizedBox(
          alignment: Alignment(_animation.value, 0),
          widthFactor: 0.3,
          child: Container(
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(widget.height / 2),
            ),
          ),
        );
      },
    );
  }
}
