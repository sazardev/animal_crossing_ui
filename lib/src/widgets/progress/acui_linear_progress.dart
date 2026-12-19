import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_painters.dart';

part 'parts/linear_progress_painters.dart';
part 'parts/linear_progress_palette.dart';

/// Size of [ACUILinearProgress]: 14 / 24 / 32px tall.
enum ACUIProgressSize { small, middle, large }

/// Preset tones for [ACUILinearProgress].
enum ACUIProgressTone { teal, yellow, green, brown, pink }

/// Where the percentage label sits relative to the progress track.
enum ACUIProgressLabelPosition { left, right }

/// The outlined, pill-shaped Animal Island progress bar.
///
/// Dotted cream track with a 2px tan outline, mint vertical gradient fill with
/// a top highlight, tone presets, optional percentage label and smooth 600ms
/// width transitions. Pass `value: null` for an indeterminate sliding bar.
class ACUILinearProgress extends StatelessWidget {
  const ACUILinearProgress({
    this.value,
    this.color,
    this.backgroundColor,
    this.height,
    this.size = ACUIProgressSize.middle,
    this.tone = ACUIProgressTone.teal,
    this.showLabel = false,
    this.labelPosition = ACUIProgressLabelPosition.right,
    this.semanticLabel,
    super.key,
  });

  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double? height;
  final ACUIProgressSize size;
  final ACUIProgressTone tone;
  final bool showLabel;
  final ACUIProgressLabelPosition labelPosition;

  /// Optional accessibility label for the progress bar.
  final String? semanticLabel;

  double get _height =>
      height ??
      switch (size) {
        ACUIProgressSize.small => 14,
        ACUIProgressSize.middle => 24,
        ACUIProgressSize.large => 32,
      };

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final progress = value?.clamp(0.0, 1.0);
    final track = _ProgressTrack(
      height: _height,
      progress: progress,
      colors: _ProgressPalette.fillColors(
        tone: tone,
        color:
            color ??
            (tone == ACUIProgressTone.teal ? theme.primaryColor : null),
        done: value != null && value! >= 1.0,
      ),
      backgroundColor: backgroundColor ?? theme.backgroundColor,
    );

    final label = Text(
      '${((progress ?? 0) * 100).round()}%',
      style: ACUITextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w700,
        color: theme.bodyTextColor,
        letterSpacing: 0.28,
      ),
    );
    final visual = !showLabel
        ? track
        : Row(
            children: [
              if (labelPosition == ACUIProgressLabelPosition.left) ...[
                label,
                const SizedBox(width: 12),
              ],
              Expanded(child: track),
              if (labelPosition == ACUIProgressLabelPosition.right) ...[
                const SizedBox(width: 12),
                SizedBox(
                  width: 44,
                  child: Align(alignment: Alignment.centerRight, child: label),
                ),
              ],
            ],
          );
    return Semantics(
      container: true,
      label: semanticLabel ?? 'Progress',
      value: progress == null ? 'Loading' : '${(progress * 100).round()}%',
      child: ExcludeSemantics(child: visual),
    );
  }
}

class _ProgressTrack extends StatelessWidget {
  const _ProgressTrack({
    required this.height,
    required this.progress,
    required this.colors,
    required this.backgroundColor,
  });

  final double height;
  final double? progress;
  final List<Color> colors;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: ACUIProgressTrackPainter(trackColor: backgroundColor),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(height / 2),
                child: progress == null
                    ? _IndeterminateFill(colors: colors)
                    : TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 600),
                        curve: ACUIAnimations.standard,
                        builder: (context, animatedValue, _) {
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              Positioned.fill(
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: animatedValue,
                                  child: CustomPaint(
                                    painter: _ProgressFillPainter(
                                      colors: colors,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
