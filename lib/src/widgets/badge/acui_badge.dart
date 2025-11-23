import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// A badge widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUIBadge extends StatelessWidget {
  const ACUIBadge({
    required this.child,
    this.label,
    this.badgeColor,
    this.textColor,
    this.offset = const Offset(0, 0),
    this.showBadge = true,
    super.key,
  });

  final Widget child;
  final String? label;
  final Color? badgeColor;
  final Color? textColor;
  final Offset offset;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBadgeColor = badgeColor ?? theme.errorColor;
    final effectiveTextColor = textColor ?? theme.surfaceColor;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (showBadge)
          Positioned(
            right: offset.dx,
            top: offset.dy,
            child: Container(
              padding: label != null
                  ? const EdgeInsets.symmetric(horizontal: 6, vertical: 2)
                  : null,
              constraints: label != null
                  ? null
                  : const BoxConstraints(minWidth: 16, minHeight: 16),
              decoration: BoxDecoration(
                color: effectiveBadgeColor,
                shape: label != null ? BoxShape.rectangle : BoxShape.circle,
                borderRadius: label != null ? BorderRadius.circular(8) : null,
              ),
              child: label != null
                  ? Center(
                      child: Text(
                        label!,
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: effectiveTextColor,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
      ],
    );
  }
}
