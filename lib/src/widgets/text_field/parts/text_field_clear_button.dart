part of '../acui_text_field.dart';

class _ClearButton extends StatefulWidget {
  const _ClearButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_ClearButton> createState() => _ClearButtonState();
}

class _ClearButtonState extends State<_ClearButton> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final glyphColor = _hovered || _focused
        ? theme.bodyTextColor
        : theme.textDisabledColor;

    return Semantics(
      button: true,
      label: 'Clear text',
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: SizedBox(
              width: 28,
              height: 28,
              child: Center(
                child: AnimatedContainer(
                  duration: ACUIAnimations.fast,
                  curve: ACUIAnimations.standard,
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _hovered
                        ? ACUIReferenceColors.inputClearHover
                        : ACUIReferenceColors.transparent,
                    shape: BoxShape.circle,
                    border: _focused
                        ? Border.all(color: theme.bodyTextColor, width: 2)
                        : null,
                  ),
                  child: ExcludeSemantics(
                    child: Text(
                      '×',
                      style: TextStyle(
                        fontFamily: ACUITextStyles.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1,
                        color: glyphColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
