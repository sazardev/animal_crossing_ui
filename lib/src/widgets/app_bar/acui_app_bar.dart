import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';

/// Animals Crossing style application bar: cream parchment surface, 2px
/// hairline bottom border, bold brown 20px title, rounded leading slot and
/// hoverable action items.
class ACUIAppBar extends StatelessWidget {
  const ACUIAppBar({
    this.leading,
    this.title,
    this.actions = const [],
    this.backgroundColor,
    this.height = 56.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.centerTitle = false,
    this.borderColor,
    super.key,
  });

  final Widget? leading;
  final Widget? title;
  final List<Widget> actions;
  final Color? backgroundColor;
  final double height;
  final EdgeInsets padding;
  final bool centerTitle;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackground = backgroundColor ?? theme.backgroundColor;
    final contrastColor = acuiForegroundOn(
      effectiveBackground,
      light: ACUIReferenceColors.white,
    );

    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveBackground,
        border: Border(
          bottom: BorderSide(
            color: borderColor ?? theme.borderLightColor,
            width: 2,
          ),
        ),
      ),
      child: DefaultTextStyle(
        style: ACUITextStyles.bodyMedium.copyWith(color: contrastColor),
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 8)],
            Expanded(
              child: Align(
                alignment: centerTitle
                    ? Alignment.center
                    : Alignment.centerLeft,
                child: title == null
                    ? const SizedBox.shrink()
                    : Semantics(
                        header: true,
                        child: DefaultTextStyle(
                          style: ACUITextStyles.headlineSmall.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: contrastColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          child: title!,
                        ),
                      ),
              ),
            ),
            if (actions.isNotEmpty) ...[
              const SizedBox(width: 8),
              for (var i = 0; i < actions.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                actions[i],
              ],
            ],
          ],
        ),
      ),
    );
  }
}
