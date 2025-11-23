import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_icon.dart';

/// A chip widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUIChip extends StatelessWidget {
  const ACUIChip({
    required this.label,
    this.onDeleted,
    this.backgroundColor,
    this.textColor,
    this.deleteIconColor,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.sm,
      vertical: ACUISpacing.xxs,
    ),
    super.key,
  });

  final Widget label;
  final VoidCallback? onDeleted;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? deleteIconColor;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor =
        backgroundColor ?? theme.primaryColor.withOpacity(0.2);
    final effectiveTextColor = textColor ?? theme.textColor;
    final effectiveDeleteIconColor = deleteIconColor ?? theme.textColor;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultTextStyle(
            style: ACUITextStyles.labelMedium.copyWith(
              color: effectiveTextColor,
            ),
            child: label,
          ),
          if (onDeleted != null) ...[
            const SizedBox(width: ACUISpacing.xxs),
            GestureDetector(
              onTap: onDeleted,
              child: ACUIIcon(
                const IconData(0xe5cd, fontFamily: 'MaterialIcons'),
                size: 18,
                color: effectiveDeleteIconColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
