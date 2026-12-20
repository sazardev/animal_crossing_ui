import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A progress tracker card for collections: title, optional caller-supplied
/// leading glyph string, contrast-aware percentage pill and a labeled progress
/// bar.
class ACUIProgressTracker extends StatelessWidget {
  const ACUIProgressTracker({
    required this.title,
    required this.current,
    required this.total,
    this.icon,
    this.showPercentage = true,
    this.color,
    super.key,
  });

  final String title;
  final int current;
  final int total;

  /// Optional leading caller-supplied glyph/emoji (legacy string API).
  final String? icon;
  final bool showPercentage;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final ratio = total <= 0 ? 0.0 : (current / total).clamp(0.0, 1.0);
    final percentage = (ratio * 100).round();
    final fillColor = color ?? theme.primaryColor;
    final onFill = acuiForegroundOn(
      fillColor,
      light: const Color(0xFFFFFFFF),
    );

    return Semantics(
      container: true,
      label:
          '$title. $current of $total${showPercentage ? ', $percentage percent' : ''}',
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.all(ACUISpacing.md),
          decoration: BoxDecoration(
            color: theme.contentColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
            border: Border.all(color: theme.borderLightColor, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  if (icon != null) ...[
                    Text(icon!, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: ACUISpacing.sm),
                  ],
                  Expanded(
                    child: Text(
                      title,
                      style: ACUITextStyles.bodyLarge.copyWith(
                        color: theme.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (showPercentage)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ACUISpacing.sm,
                        vertical: ACUISpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: fillColor.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.sm,
                        ),
                      ),
                      child: Text(
                        '$percentage%',
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: theme.textColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: ACUISpacing.sm),
              Stack(
                children: [
                  Container(
                    height: 24,
                    decoration: BoxDecoration(
                      color: theme.backgroundColor,
                      borderRadius: BorderRadius.circular(
                        ACUIBorderRadius.md,
                      ),
                      border: Border.all(
                        color: theme.borderLightColor,
                        width: 1,
                      ),
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                    child: FractionallySizedBox(
                      widthFactor: ratio,
                      child: Container(height: 24, color: fillColor),
                    ),
                  ),
                  Positioned.fill(
                    child: Center(
                      child: Text(
                        '$current / $total',
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: ratio > 0.55 ? onFill : theme.bodyTextColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
