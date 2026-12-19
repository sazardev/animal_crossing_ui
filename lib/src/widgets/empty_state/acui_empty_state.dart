import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_painters.dart';
import '../buttons/acui_button.dart';

/// Size of [ACUIEmptyState].
enum ACUIEmptyStateSize { small, medium, large }

/// A friendly "no data" placeholder in the Animal Island style.
///
/// Centered artwork, 16px bold brown title, 13px muted description with 1.8
/// line-height, optional dashed card wrapping and a primary action button.
class ACUIEmptyState extends StatelessWidget {
  const ACUIEmptyState({
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.actionLabel,
    this.bordered = false,
    this.size = ACUIEmptyStateSize.medium,
    super.key,
  });

  final String message;
  final String? title;
  final Widget? icon;
  final VoidCallback? action;
  final String? actionLabel;
  final bool bordered;
  final ACUIEmptyStateSize size;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final double paddingV = switch (size) {
      ACUIEmptyStateSize.small => 18,
      ACUIEmptyStateSize.medium => 32,
      ACUIEmptyStateSize.large => 40,
    };
    final double artwork = switch (size) {
      ACUIEmptyStateSize.small => 48,
      ACUIEmptyStateSize.medium => 80,
      ACUIEmptyStateSize.large => 104,
    };
    final double titleSize = switch (size) {
      ACUIEmptyStateSize.small => 14,
      ACUIEmptyStateSize.medium => 16,
      ACUIEmptyStateSize.large => 18,
    };
    final double messageSize = switch (size) {
      ACUIEmptyStateSize.small => 12,
      ACUIEmptyStateSize.medium => 13,
      ACUIEmptyStateSize.large => 14,
    };

    final content = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: size == ACUIEmptyStateSize.small ? 12 : 24,
        vertical: paddingV,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            SizedBox(
              width: artwork,
              height: artwork,
              child: FittedBox(fit: BoxFit.contain, child: icon),
            ),
            SizedBox(height: size == ACUIEmptyStateSize.small ? 14 : 22),
          ],
          if (title != null) ...[
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Text(
                title!,
                textAlign: TextAlign.center,
                style: ACUITextStyles.titleMedium.copyWith(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                  color: theme.textColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: ACUITextStyles.bodyMedium.copyWith(
                fontSize: messageSize,
                fontWeight: FontWeight.w500,
                height: 1.8,
                color: theme.textSecondaryColor,
              ),
            ),
          ),
          if (action != null && actionLabel != null) ...[
            const SizedBox(height: 22),
            ACUIButton(
              variant: ACUIButtonVariant.primary,
              size: ACUIButtonSize.small,
              onPressed: action,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );

    if (!bordered) return Center(child: content);

    return ClipRRect(
      borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
      child: CustomPaint(
        foregroundPainter: const ACUIDashedBorderPainter(
          color: ACUIReferenceColors.cardPatternBorder,
          strokeWidth: 1.5,
          radius: ACUIBorderRadius.card,
          dashLength: 6,
          gapLength: 4,
        ),
        child: ColoredBox(color: theme.backgroundColor, child: content),
      ),
    );
  }
}
