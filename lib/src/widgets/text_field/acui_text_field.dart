import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A text field widget with Animal Crossing style - rounded borders and flat colors.
/// Does not use Material or Cupertino dependencies.
class ACUITextField extends StatefulWidget {
  const ACUITextField({
    this.controller,
    this.placeholder = '',
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.obscureText = false,
    this.maxLines = 1,
    this.textStyle,
    this.placeholderStyle,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.md,
      vertical: ACUISpacing.sm,
    ),
    this.backgroundColor,
    this.borderColor,
    this.focusedBorderColor,
    this.textColor,
    this.placeholderColor,
    super.key,
  });

  final TextEditingController? controller;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final bool obscureText;
  final int maxLines;
  final TextStyle? textStyle;
  final TextStyle? placeholderStyle;
  final EdgeInsets padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? textColor;
  final Color? placeholderColor;

  @override
  State<ACUITextField> createState() => _ACUITextFieldState();
}

class _ACUITextFieldState extends State<ACUITextField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.surfaceColor;
    final effectiveTextColor = widget.textColor ?? theme.textColor;

    final textStyle = widget.textStyle ?? ACUITextStyles.bodyMedium;

    return Container(
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
      ),
      child: Padding(
        padding: widget.padding,
        child: EditableText(
          controller: widget.controller ?? TextEditingController(),
          focusNode: _focusNode,
          style: textStyle.copyWith(color: effectiveTextColor),
          cursorColor: theme.primaryColor,
          backgroundCursorColor: theme.primaryColor.withOpacity(0.3),
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          obscureText: widget.obscureText,
          maxLines: widget.maxLines,
        ),
      ),
    );
  }
}
