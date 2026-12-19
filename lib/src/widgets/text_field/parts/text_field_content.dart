part of '../acui_text_field.dart';

class _TextFieldContent extends StatelessWidget {
  const _TextFieldContent({
    required this.controller,
    required this.focusNode,
    required this.widget,
    required this.enabled,
    required this.isMultiline,
    required this.metrics,
    required this.visualShadows,
    required this.visualBackground,
    required this.baseStyle,
    required this.placeholderStyle,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ACUITextField widget;
  final bool enabled;
  final bool isMultiline;
  final _TextFieldMetrics metrics;
  final List<BoxShadow> visualShadows;
  final Color visualBackground;
  final TextStyle baseStyle;
  final TextStyle placeholderStyle;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final editable = EditableText(
      controller: controller,
      focusNode: focusNode,
      style: baseStyle,
      cursorColor: theme.primaryColor,
      backgroundCursorColor: theme.primaryColor.withValues(alpha: 0.3),
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      obscureText: widget.obscureText,
      maxLines: widget.maxLines,
      autofocus: widget.autofocus,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      textAlign: widget.textAlign,
      readOnly: !enabled,
    );

    final editableWithPlaceholder = Semantics(
      enabled: enabled,
      hint: widget.placeholder.isEmpty ? null : widget.placeholder,
      child: Stack(
        alignment: isMultiline ? Alignment.topLeft : Alignment.centerLeft,
        children: [
          if (controller.text.isEmpty && widget.placeholder.isNotEmpty)
            ExcludeSemantics(
              child: IgnorePointer(
                child: Text(
                  widget.placeholder,
                  style: placeholderStyle,
                  maxLines: widget.maxLines,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          editable,
        ],
      ),
    );

    final affixStyle = baseStyle.copyWith(
      color: ACUIReferenceColors.inputAffix,
    );

    final inner = Row(
      crossAxisAlignment: isMultiline
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        if (widget.prefix != null) ...[
          DefaultTextStyle(style: affixStyle, child: widget.prefix!),
          const SizedBox(width: 6),
        ],
        Expanded(child: editableWithPlaceholder),
        if (widget.allowClear && controller.text.isNotEmpty && enabled) ...[
          const SizedBox(width: 4),
          _ClearButton(onTap: onClear),
        ],
        if (widget.suffix != null) ...[
          const SizedBox(width: 6),
          DefaultTextStyle(style: affixStyle, child: widget.suffix!),
        ],
      ],
    );

    final effectivePadding =
        widget.padding ??
        (isMultiline
            ? EdgeInsets.symmetric(
                horizontal: metrics.horizontalPadding,
                vertical: metrics.fontSize,
              )
            : EdgeInsets.symmetric(horizontal: metrics.horizontalPadding));

    return AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      height: isMultiline ? null : metrics.height,
      constraints: isMultiline
          ? BoxConstraints(minHeight: metrics.height)
          : null,
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: visualBackground,
        borderRadius: BorderRadius.circular(metrics.radius),
        boxShadow: enabled ? visualShadows : const [],
      ),
      child: inner,
    );
  }
}
