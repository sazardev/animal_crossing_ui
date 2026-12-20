import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../common/acui_selection_box.dart';

/// An Animal Island radio: same splash-circle look as the checkbox with a
/// self-drawing white checkmark. Works for any value type [T].
class ACUIRadio<T> extends StatelessWidget {
  const ACUIRadio({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor,
    this.activeBorderColor,
    this.inactiveColor,
    this.inactiveBorderColor,
    this.fillColor,
    this.size = 22.0,
    this.label,
    this.labelStyle,
    this.showSplash = true,
    this.semanticLabel,
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Color? activeColor;
  final Color? activeBorderColor;
  final Color? inactiveColor;
  final Color? inactiveBorderColor;

  /// Legacy name for the checkmark color. Defaults to white.
  final Color? fillColor;
  final double size;
  final Widget? label;
  final TextStyle? labelStyle;
  final bool showSplash;
  final String? semanticLabel;

  bool get _isSelected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    final toggle = enabled
        ? () {
            ACUISounds.play(context, ACUISound.select);
            onChanged!(value);
          }
        : null;
    final box = ACUISelectionBox(
      selected: _isSelected,
      onChanged: toggle,
      size: size,
      activeColor: activeColor,
      activeBorderColor: activeBorderColor,
      inactiveColor: inactiveColor,
      inactiveBorderColor: inactiveBorderColor,
      checkColor: fillColor,
      showSplash: showSplash,
      isRadio: true,
      semanticLabel: label == null ? semanticLabel : null,
      excludeSemantics: label != null,
    );

    if (label == null) return box;

    return MergeSemantics(
      child: Semantics(
        checked: _isSelected,
        inMutuallyExclusiveGroup: true,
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
                  selected: _isSelected,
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

/// A radio option with title and optional subtitle in a tappable row.
class ACUIRadioListTile<T> extends StatefulWidget {
  const ACUIRadioListTile({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.title,
    this.subtitle,
    this.activeColor,
    this.inactiveColor,
    this.fillColor,
    this.radioSize = 22.0,
    this.padding = const EdgeInsets.symmetric(vertical: 11.0, horizontal: 12.0),
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Widget title;
  final Widget? subtitle;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? fillColor;
  final double radioSize;
  final EdgeInsets padding;

  @override
  State<ACUIRadioListTile<T>> createState() => _ACUIRadioListTileState<T>();
}

class _ACUIRadioListTileState<T> extends State<ACUIRadioListTile<T>> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final enabled = widget.onChanged != null;
    final selected = widget.value == widget.groupValue;
    final select = enabled
        ? () {
            ACUISounds.play(context, ACUISound.select);
            widget.onChanged!(widget.value);
          }
        : null;

    return MergeSemantics(
      child: Semantics(
        checked: selected,
        inMutuallyExclusiveGroup: true,
        enabled: enabled,
        child: MouseRegion(
          cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          onEnter: (_) {
            setState(() => _hovered = true);
            if (enabled) ACUISounds.hover(context);
          },
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: select,
            child: AnimatedContainer(
              duration: ACUIAnimations.fast,
              curve: ACUIAnimations.standard,
              padding: widget.padding,
              decoration: BoxDecoration(
                color: _hovered && enabled
                    ? theme.secondaryBackgroundColor.withValues(alpha: 0.7)
                    : ACUIReferenceColors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  ACUISelectionBox(
                    selected: selected,
                    onChanged: select,
                    size: widget.radioSize,
                    activeColor: widget.activeColor,
                    inactiveColor: widget.inactiveColor,
                    checkColor: widget.fillColor,
                    isRadio: true,
                    excludeSemantics: true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DefaultTextStyle(
                          style: ACUITextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: enabled
                                ? (selected
                                      ? theme.textColor
                                      : theme.bodyTextColor)
                                : theme.textDisabledColor,
                          ),
                          child: widget.title,
                        ),
                        if (widget.subtitle != null) ...[
                          const SizedBox(height: 2),
                          DefaultTextStyle(
                            style: ACUITextStyles.bodySmall.copyWith(
                              color: enabled
                                  ? theme.textSecondaryColor
                                  : theme.textDisabledColor,
                            ),
                            child: widget.subtitle!,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
