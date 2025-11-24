import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A fossil display widget with Animal Crossing style - museum donations! 🦴
class ACUIFossilDisplay extends StatelessWidget {
  const ACUIFossilDisplay({
    required this.name,
    required this.isDonated,
    this.icon,
    this.onTap,
    this.size = 100,
    super.key,
  });

  final String name;
  final bool isDonated;
  final Widget? icon;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        padding: const EdgeInsets.all(ACUISpacing.sm),
        decoration: BoxDecoration(
          color: theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Fossil icon or placeholder
            Container(
              width: size - 32,
              height: size - 32,
              decoration: BoxDecoration(
                color: isDonated
                    ? theme.successColor.withValues(alpha: 0.1)
                    : theme.backgroundColor,
                borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  icon ??
                      Text(
                        '🦴',
                        style: TextStyle(
                          fontSize: size * 0.4,
                          color: isDonated
                              ? theme.successColor
                              : theme.textColor.withValues(alpha: 0.3),
                        ),
                      ),
                  // Donated checkmark
                  if (isDonated)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: theme.successColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '✓',
                            style: TextStyle(
                              color: theme.surfaceColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: ACUISpacing.xs),
            // Name
            Text(
              name,
              style: ACUITextStyles.labelSmall.copyWith(color: theme.textColor),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
