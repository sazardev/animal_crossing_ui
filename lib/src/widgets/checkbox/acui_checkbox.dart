import 'package:flutter/widgets.dart';

import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_text_styles.dart';
import '../common/acui_selection_box.dart';

/// An Animal Island checkbox: circular cream box, tan border, mint fill and a
/// white checkmark that draws itself in with a six-dot splash burst.
///
/// Pass an optional [label] to render an inline tappable label. When
/// [onChanged] is null the checkbox is disabled.
class ACUICheckbox extends StatelessWidget {
  const ACUICheckbox({
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.activeBorderColor,
    this.inactiveColor,
    this.inactiveBorderColor,
    this.checkColor,
    this.size = 22.0,
    this.label,
    this.labelStyle,
    this.showSplash = true,
    this.semanticLabel,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? activeBorderColor;
  final Color? inactiveColor;
  final Color? inactiveBorderColor;
  final Color? checkColor;
  final double size;
  final Widget? label;
  final TextStyle? labelStyle;
  final bool showSplash;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    final toggle = enabled
        ? () {
            ACUISounds.play(context, ACUISound.toggle);
            onChanged!(!value);
          }
        : null;

    final box = ACUISelectionBox(
      selected: value,
      onChanged: toggle,
      size: size,
      activeColor: activeColor,
      activeBorderColor: activeBorderColor,
      inactiveColor: inactiveColor,
      inactiveBorderColor: inactiveBorderColor,
      checkColor: checkColor,
      showSplash: showSplash,
      semanticLabel: label == null ? semanticLabel : null,
      excludeSemantics: label != null,
    );

    if (label == null) return box;

    return MergeSemantics(
      child: Semantics(
        checked: value,
        enabled: enabled,
        label: semanticLabel,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: toggle,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                box,
                const SizedBox(width: 8),
                ACUISelectionLabel(
                  label: label!,
                  selected: value,
                  enabled: enabled,
                  style: labelStyle ?? ACUITextStyles.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
