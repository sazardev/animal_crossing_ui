import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A text field widget with Animal Crossing style - rounded borders, flat colors,
/// and playful animations! Now with hover effects and smooth transitions! ✨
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
  late TextEditingController _effectiveController;
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _effectiveController = widget.controller ?? TextEditingController();
    _effectiveController.addListener(_onTextChanged);
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onTextChanged() {
    setState(() {}); // Rebuild to update placeholder visibility
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTextChanged);
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    // Color de fondo que cambia según el estado - sin sombras! 🏝️
    final effectiveBackgroundColor = _isFocused
        ? theme.primaryColor.withOpacity(
            0.12,
          ) // Color más visible cuando está enfocado
        : _isHovered
        ? theme.primaryColor.withOpacity(0.06) // Color sutil en hover
        : theme.surfaceColor.withOpacity(0.8); // Color normal

    final effectiveTextColor = widget.textColor ?? theme.textColor;
    final effectivePlaceholderColor =
        widget.placeholderColor ?? theme.textColor.withOpacity(0.4);

    final textStyle = widget.textStyle ?? ACUITextStyles.bodyMedium;
    final placeholderStyle =
        widget.placeholderStyle ??
        ACUITextStyles.bodyMedium.copyWith(
          color: effectivePlaceholderColor,
          fontWeight: FontWeight.w400,
        );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: effectiveBackgroundColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
          // Sin borde ni sombra - estilo flat puro de Animal Crossing! 🏝️
        ),
        child: Padding(
          padding: widget.padding,
          child: Stack(
            children: [
              // Placeholder con animación de fade
              if (widget.placeholder.isNotEmpty)
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _effectiveController.text.isEmpty ? 1.0 : 0.0,
                  child: IgnorePointer(
                    child: Text(widget.placeholder, style: placeholderStyle),
                  ),
                ),
              // Campo editable
              EditableText(
                controller: _effectiveController,
                focusNode: _focusNode,
                style: textStyle.copyWith(color: effectiveTextColor),
                cursorColor: theme.primaryColor,
                backgroundCursorColor: theme.primaryColor.withOpacity(0.3),
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                obscureText: widget.obscureText,
                maxLines: widget.maxLines,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
