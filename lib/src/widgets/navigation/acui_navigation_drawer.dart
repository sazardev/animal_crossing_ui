import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// A navigation drawer widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUINavigationDrawer extends StatelessWidget {
  const ACUINavigationDrawer({
    required this.children,
    this.header,
    this.footer,
    this.backgroundColor,
    this.width = 280,
    super.key,
  });

  final List<Widget> children;
  final Widget? header;
  final Widget? footer;
  final Color? backgroundColor;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.surfaceColor;

    return Container(
      width: width,
      decoration: BoxDecoration(color: effectiveBackgroundColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) header!,
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(ACUISpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
          if (footer != null) ...[
            Container(height: 2, color: theme.borderColor),
            footer!,
          ],
        ],
      ),
    );
  }
}

/// A navigation drawer item widget.
class ACUINavigationDrawerItem extends StatelessWidget {
  const ACUINavigationDrawerItem({
    required this.label,
    required this.onTap,
    this.icon,
    this.selected = false,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final Widget? icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(ACUISpacing.md),
        margin: const EdgeInsets.only(bottom: ACUISpacing.xs),
        decoration: BoxDecoration(
          color: selected
              ? theme.primaryColor.withOpacity(0.2)
              : const Color(0x00000000),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: ACUISpacing.sm)],
            Expanded(
              child: Text(
                label,
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: selected ? theme.primaryColor : theme.textColor,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
