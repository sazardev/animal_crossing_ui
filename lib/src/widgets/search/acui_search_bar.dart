import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// A search bar widget with Animal Crossing style - rounded and flat.
/// Does not use Material or Cupertino dependencies.
class ACUISearchBar extends StatefulWidget {
  const ACUISearchBar({
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.placeholder = 'Search...',
    this.backgroundColor,
    this.textColor,
    this.placeholderColor,
    this.iconColor,
    this.showClearButton = true,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.md,
      vertical: ACUISpacing.sm,
    ),
    super.key,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String placeholder;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? placeholderColor;
  final Color? iconColor;
  final bool showClearButton;
  final EdgeInsets padding;

  @override
  State<ACUISearchBar> createState() => _ACUISearchBarState();
}

class _ACUISearchBarState extends State<ACUISearchBar> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_handleTextChange);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_handleTextChange);
    }
    super.dispose();
  }

  void _handleTextChange() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
    widget.onChanged?.call(_controller.text);
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final backgroundColor = widget.backgroundColor ?? theme.surfaceColor;
    final textColor = widget.textColor ?? theme.textColor;
    final iconColor = widget.iconColor ?? theme.textSecondaryColor;

    return Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
      ),
      child: Row(
        children: [
          ACUISvgIcon(
            ACUISvgIcons.check, // Using check icon as search placeholder
            size: 18.0,
            color: iconColor,
          ),
          const SizedBox(width: ACUISpacing.sm),
          Expanded(
            child: EditableText(
              controller: _controller,
              focusNode: FocusNode(),
              style: ACUITextStyles.bodyMedium.copyWith(color: textColor),
              cursorColor: theme.primaryColor,
              backgroundCursorColor: theme.primaryColor.withOpacity(0.3),
              onSubmitted: widget.onSubmitted,
              textAlign: TextAlign.left,
            ),
          ),
          if (widget.showClearButton && _hasText) ...[
            const SizedBox(width: ACUISpacing.sm),
            GestureDetector(
              onTap: _clearText,
              child: ACUISvgIcon(
                ACUISvgIcons.close,
                size: 16.0,
                color: iconColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
