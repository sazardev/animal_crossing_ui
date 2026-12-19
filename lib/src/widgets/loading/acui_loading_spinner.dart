import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';
import 'acui_loading_style.dart';

export 'acui_loading_style.dart';

part 'parts/loading_painters.dart';
part 'parts/loading_variants.dart';

/// Animated Animal Island loading indicator with six visual styles.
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
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _durationForStyle(widget.style),
  )..repeat();

  @override
  void didUpdateWidget(ACUILoadingSpinner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.style != widget.style) {
      _controller.duration = _durationForStyle(widget.style);
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Duration _durationForStyle(ACUILoadingStyle style) {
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
    final spinner = _buildIndicator(context);
    return Semantics(
      label: widget.text ?? 'Loading',
      child: ExcludeSemantics(child: spinner),
    );
  }

  Widget _buildIndicator(BuildContext context) {
    final theme = ACUITheme.of(context);
    final color = widget.color ?? theme.primaryColor;
    switch (widget.style) {
      case ACUILoadingStyle.spinner:
        return _SpinnerLoading(
          controller: _controller,
          color: color,
          size: widget.size,
          strokeWidth: widget.strokeWidth,
        );
      case ACUILoadingStyle.dots:
        return _DotsLoading(
          controller: _controller,
          color: color,
          size: widget.size,
        );
      case ACUILoadingStyle.typing:
        return _TypingLoading(
          controller: _controller,
          color: color,
          text: widget.text,
        );
      case ACUILoadingStyle.fallingLetters:
        return _FallingLettersLoading(
          controller: _controller,
          color: color,
          size: widget.size,
          text: widget.text,
        );
      case ACUILoadingStyle.leaf:
        return _LeafLoading(
          controller: _controller,
          color: color,
          size: widget.size,
        );
      case ACUILoadingStyle.bells:
        return _BellsLoading(
          controller: _controller,
          color: color,
          size: widget.size,
        );
    }
  }
}
