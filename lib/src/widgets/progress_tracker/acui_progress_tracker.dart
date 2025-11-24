import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A progress tracker widget with Animal Crossing style - track your collections! 📊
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
  final String? icon; // Emoji
  final bool showPercentage;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final percentage = (current / total * 100).round();
    final progress = current / total;

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.md),
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            children: [
              if (icon != null) ...[
                Text(icon!, style: const TextStyle(fontSize: 24)),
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
                    color: (color ?? theme.primaryColor).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                  ),
                  child: Text(
                    '$percentage%',
                    style: ACUITextStyles.labelSmall.copyWith(
                      color: color ?? theme.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: ACUISpacing.sm),
          // Progress bar
          Stack(
            children: [
              // Background
              Container(
                height: 24,
                decoration: BoxDecoration(
                  color: theme.backgroundColor,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                ),
              ),
              // Progress fill
              FractionallySizedBox(
                widthFactor: progress.clamp(0.0, 1.0),
                child: Container(
                  height: 24,
                  decoration: BoxDecoration(
                    color: color ?? theme.primaryColor,
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                  ),
                ),
              ),
              // Count text
              Positioned.fill(
                child: Center(
                  child: Text(
                    '$current / $total',
                    style: ACUITextStyles.labelSmall.copyWith(
                      color: progress > 0.5
                          ? theme.surfaceColor
                          : theme.textColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
