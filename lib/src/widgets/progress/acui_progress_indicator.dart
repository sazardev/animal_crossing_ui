import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_motion.dart';

part 'parts/ring_painter.dart';

/// Circular Animal Island progress ring with a mint gradient arc and a soft
/// cream track. Pass `value: null` for an indeterminate spinner.
class ACUIProgressIndicator extends StatefulWidget {
  const ACUIProgressIndicator({
    this.value,
    this.color,
    this.backgroundColor,
    this.strokeWidth = 4.0,
    this.size = 40.0,
    this.semanticLabel,
    super.key,
  });

  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final double size;

  /// Optional accessibility label for the ring.
  final String? semanticLabel;

  @override
  State<ACUIProgressIndicator> createState() => _ACUIProgressIndicatorState();
}

class _ACUIProgressIndicatorState extends State<ACUIProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );

  @override
  void initState() {
    super.initState();
    if (widget.value == null) _controller.repeat();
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
    final baseColor = widget.color ?? theme.primaryColor;
    final trackColor = widget.backgroundColor ?? theme.borderLightColor;

    Widget ring;
    if (widget.value == null) {
      ring = CustomPaint(
        painter: _RingPainter(
          progress: null,
          color: baseColor,
          trackColor: trackColor,
          strokeWidth: widget.strokeWidth,
          animation: _controller,
        ),
      );
    } else {
      final target = widget.value!.clamp(0.0, 1.0);
      ring = TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: target),
        duration: ACUIAnimations.progress,
        curve: ACUIAnimations.standard,
        builder: (context, animated, _) {
          return CustomPaint(
            painter: _RingPainter(
              progress: animated,
              color: baseColor,
              trackColor: trackColor,
              strokeWidth: widget.strokeWidth,
              animation: _controller,
            ),
          );
        },
      );
    }

    final percent = widget.value == null
        ? 'Loading'
        : '${((widget.value!.clamp(0.0, 1.0)) * 100).round()}%';
    return Semantics(
      container: true,
      label: widget.semanticLabel ?? 'Progress',
      value: percent,
      child: ExcludeSemantics(
        child: SizedBox(
          width: widget.size,
          height: widget.size,
          child: ring,
        ),
      ),
    );
  }
}
