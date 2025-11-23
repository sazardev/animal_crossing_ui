import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// An app bar widget with Animal Crossing style - flat design with rounded elements.
/// Does not use Material or Cupertino dependencies.
class ACUIAppBar extends StatelessWidget {
  const ACUIAppBar({
    this.leading,
    this.title,
    this.actions = const [],
    this.backgroundColor,
    this.height = 56.0,
    this.padding = const EdgeInsets.symmetric(horizontal: ACUISpacing.md),
    super.key,
  });

  final Widget? leading;
  final Widget? title;
  final List<Widget> actions;
  final Color? backgroundColor;
  final double height;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.primaryColor;

    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(color: effectiveBackgroundColor),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: ACUISpacing.sm),
          ],
          if (title != null)
            Expanded(
              child: DefaultTextStyle(
                style: ACUITextStyles.headlineSmall.copyWith(
                  color: theme.surfaceColor,
                ),
                child: title!,
              ),
            ),
          if (actions.isNotEmpty) ...[
            const SizedBox(width: ACUISpacing.sm),
            ...actions.map(
              (action) => Padding(
                padding: const EdgeInsets.only(left: ACUISpacing.xs),
                child: action,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
