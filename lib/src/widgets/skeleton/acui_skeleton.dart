import 'package:flutter/widgets.dart';

import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';

/// A warm cream skeleton placeholder with a soft shimmer sweep.
///
/// Use [width]/[height] for blocks, or [circle] for avatar placeholders.
class ACUISkeleton extends StatefulWidget {
  const ACUISkeleton({
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius = 12,
    this.circle = false,
    this.baseColor,
    this.highlightColor,
    super.key,
  });

  final double width;
  final double height;
  final double borderRadius;
  final bool circle;
  final Color? baseColor;
  final Color? highlightColor;

  @override
  State<ACUISkeleton> createState() => _ACUISkeletonState();
}

class _ACUISkeletonState extends State<ACUISkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.baseColor ?? ACUIReferenceColors.skeletonBase;
    final highlight =
        widget.highlightColor ?? ACUIReferenceColors.skeletonHighlight;
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value * 2.4 - 0.6;
          return Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              shape: widget.circle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: widget.circle
                  ? null
                  : BorderRadius.circular(widget.borderRadius),
              gradient: LinearGradient(
                begin: Alignment(t - 0.6, -0.2),
                end: Alignment(t + 0.6, 0.2),
                colors: [base, highlight, base],
                stops: const [0.25, 0.5, 0.75],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Multiple skeleton lines with a configurable count and spacing.
class ACUISkeletonText extends StatelessWidget {
  const ACUISkeletonText({
    this.lines = 3,
    this.lineHeight = 12,
    this.spacing = 10,
    this.lastLineWidthFactor = 0.6,
    super.key,
  });

  final int lines;
  final double lineHeight;
  final double spacing;
  final double lastLineWidthFactor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < lines; i++) ...[
          if (i > 0) SizedBox(height: spacing),
          FractionallySizedBox(
            widthFactor: i == lines - 1 ? lastLineWidthFactor : 1,
            child: ACUISkeleton(
              height: lineHeight,
              borderRadius: lineHeight / 2,
              baseColor: ACUIColors.backgroundSecondary,
              highlightColor: ACUIColors.background,
            ),
          ),
        ],
      ],
    );
  }
}
