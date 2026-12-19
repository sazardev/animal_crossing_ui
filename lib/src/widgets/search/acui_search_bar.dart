import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';

import '../../theme/acui_motion.dart';

part 'parts/search_parts.dart';

/// A pill-shaped Animal Island search input.
///
/// Uses the cream input surface, warm tan outline, yellow focus ring, a drawn
/// magnifier icon and a round clear button.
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
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    this.autofocus = false,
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
  final bool autofocus;

  @override
  State<ACUISearchBar> createState() => _ACUISearchBarState();
}

class _ACUISearchBarState extends State<ACUISearchBar> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late bool _ownsController;
  bool _hasText = false;
  bool _focused = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_handleTextChange);
    _focusNode = FocusNode()..addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(ACUISearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _controller.removeListener(_handleTextChange);
      if (_ownsController) _controller.dispose();
      _ownsController = widget.controller == null;
      _controller = widget.controller ?? TextEditingController();
      _hasText = _controller.text.isNotEmpty;
      _controller.addListener(_handleTextChange);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChange);
    if (_ownsController) _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleTextChange() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
    widget.onChanged?.call(_controller.text);
  }

  void _handleFocusChange() {
    setState(() => _focused = _focusNode.hasFocus);
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final backgroundColor = widget.backgroundColor ?? theme.inputColor;
    final textColor = widget.textColor ?? ACUIReferenceColors.inputText;
    final placeholderColor = widget.placeholderColor ?? theme.textDisabledColor;
    final iconColor = widget.iconColor ?? ACUIReferenceColors.inputAffix;

    final shadows = _focused
        ? [
            const BoxShadow(
              color: ACUIColors.focusYellowDark,
              offset: Offset(0, 3),
            ),
            BoxShadow(
              color: theme.focusColor.withValues(alpha: 0.15),
              spreadRadius: 3,
            ),
          ]
        : [
            BoxShadow(
              color: _hovered
                  ? ACUIColors.shadowInputHover
                  : ACUIColors.shadowInput,
              offset: const Offset(0, 3),
            ),
          ];

    return MouseRegion(
      cursor: SystemMouseCursors.text,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: _focusNode.requestFocus,
        child: AnimatedContainer(
          duration: ACUIAnimations.normal,
          curve: ACUIAnimations.standard,
          constraints: const BoxConstraints(minHeight: 40),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(50),
            boxShadow: shadows,
          ),
          child: Row(
            children: [
              ExcludeSemantics(
                child: CustomPaint(
                  size: const Size(18, 18),
                  painter: _SearchIconPainter(color: iconColor),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Semantics(
                  hint: widget.placeholder.isEmpty ? null : widget.placeholder,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      if (!_hasText)
                        ExcludeSemantics(
                          child: IgnorePointer(
                            child: Text(
                              widget.placeholder,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ACUITextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w400,
                                color: placeholderColor,
                              ),
                            ),
                          ),
                        ),
                      EditableText(
                        controller: _controller,
                        focusNode: _focusNode,
                        autofocus: widget.autofocus,
                        style: ACUITextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          color: textColor,
                        ),
                        cursorColor: theme.primaryColor,
                        backgroundCursorColor: theme.primaryColor.withValues(
                          alpha: 0.3,
                        ),
                        onSubmitted: widget.onSubmitted,
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.showClearButton && _hasText) ...[
                const SizedBox(width: 8),
                _SearchClearButton(
                  color: theme.textDisabledColor,
                  hoverColor: theme.bodyTextColor,
                  onTap: _clearText,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
