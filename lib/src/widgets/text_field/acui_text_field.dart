import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_motion.dart';

part 'parts/text_field_clear_button.dart';
part 'parts/text_field_content.dart';
part 'parts/text_field_style.dart';

/// Size variants for [ACUITextField].
enum ACUITextFieldSize { small, middle, large }

/// Validation status of [ACUITextField]. Status shadows always render.
enum ACUITextFieldStatus { none, error, warning }

/// A pill-shaped Animal Island input field.
///
/// Cream input surface, warm tan border, yellow focus ring and an optional
/// pixel-stacked 3D shadow (`shadow: true`). Supports prefix/suffix widgets,
/// clear button, validation status and multiline text.
class ACUITextField extends StatefulWidget {
  const ACUITextField({
    this.controller,
    this.focusNode,
    this.placeholder = '',
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.obscureText = false,
    this.maxLines = 1,
    this.autofocus = false,
    this.keyboardType,
    this.textInputAction,
    this.textAlign = TextAlign.start,
    this.textStyle,
    this.placeholderStyle,
    this.padding,
    this.backgroundColor,
    this.borderColor,
    this.focusedBorderColor,
    this.textColor,
    this.placeholderColor,
    this.size = ACUITextFieldSize.middle,
    this.status = ACUITextFieldStatus.none,
    this.shadow = false,
    this.prefix,
    this.suffix,
    this.allowClear = false,
    this.onClear,
    super.key,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final bool obscureText;
  final int? maxLines;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextAlign textAlign;
  final TextStyle? textStyle;
  final TextStyle? placeholderStyle;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? textColor;
  final Color? placeholderColor;
  final ACUITextFieldSize size;
  final ACUITextFieldStatus status;
  final bool shadow;
  final Widget? prefix;
  final Widget? suffix;
  final bool allowClear;
  final VoidCallback? onClear;

  @override
  State<ACUITextField> createState() => _ACUITextFieldState();
}

class _ACUITextFieldState extends State<ACUITextField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late bool _ownsController;
  late bool _ownsFocusNode;
  bool _hovered = false;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _ownsFocusNode = widget.focusNode == null;
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _controller.addListener(_handleTextChanged);
    _focusNode.addListener(_handleFocusChanged);
    _focused = _focusNode.hasFocus;
  }

  @override
  void didUpdateWidget(ACUITextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _controller.removeListener(_handleTextChanged);
      if (_ownsController) _controller.dispose();
      _ownsController = widget.controller == null;
      _controller = widget.controller ?? TextEditingController();
      _controller.addListener(_handleTextChanged);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_handleFocusChanged);
      if (_ownsFocusNode) _focusNode.dispose();
      _ownsFocusNode = widget.focusNode == null;
      _focusNode = widget.focusNode ?? FocusNode();
      _focusNode.addListener(_handleFocusChanged);
    }
  }

  void _handleTextChanged() {
    if (mounted) setState(() {});
  }

  void _handleFocusChanged() {
    if (!mounted) return;
    setState(() => _focused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChanged);
    _focusNode.removeListener(_handleFocusChanged);
    if (_ownsController) _controller.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  void _clear() {
    ACUISounds.play(context, ACUISound.select);
    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
    _focusNode.requestFocus();
  }

  TextStyle _baseStyle(_TextFieldVisuals visuals, _TextFieldMetrics metrics) {
    return (widget.textStyle ?? ACUITextStyles.bodyMedium).copyWith(
      fontSize: metrics.fontSize,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.01 * metrics.fontSize,
      color: visuals.textColor,
    );
  }

  TextStyle _placeholderStyle(
    _TextFieldVisuals visuals,
    _TextFieldMetrics metrics,
  ) {
    return (widget.placeholderStyle ?? ACUITextStyles.bodyMedium).copyWith(
      fontSize: metrics.fontSize,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.01 * metrics.fontSize,
      color: visuals.placeholderColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final enabled = widget.enabled;
    final isMultiline = (widget.maxLines ?? 1) > 1;
    final metrics = _TextFieldMetrics.resolve(widget.size);
    final visuals = _TextFieldVisuals.resolve(
      widget: widget,
      theme: theme,
      enabled: enabled,
      hovered: _hovered,
      focused: _focused,
      metrics: metrics,
    );
    final baseStyle = _baseStyle(visuals, metrics);
    final placeholderStyle = _placeholderStyle(visuals, metrics);

    final content = _TextFieldContent(
      controller: _controller,
      focusNode: _focusNode,
      widget: widget,
      enabled: enabled,
      isMultiline: isMultiline,
      metrics: metrics,
      visualShadows: visuals.shadows,
      visualBackground: visuals.background,
      baseStyle: baseStyle,
      placeholderStyle: placeholderStyle,
      onClear: _clear,
    );

    final field = MouseRegion(
      cursor: enabled ? SystemMouseCursors.text : SystemMouseCursors.forbidden,
      onEnter: (_) {
        if (enabled) setState(() => _hovered = true);
      },
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: enabled ? _focusNode.requestFocus : null,
        child: content,
      ),
    );

    final guarded = ExcludeFocus(excluding: !enabled, child: field);
    return enabled ? guarded : Opacity(opacity: 0.6, child: guarded);
  }
}
