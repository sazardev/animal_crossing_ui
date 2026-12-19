part of '../acui_time_picker.dart';

/// Stepper column with up/down arrows and a large numeric display.
class _NumberPickerColumn extends StatelessWidget {
  const _NumberPickerColumn({
    required this.value,
    required this.label,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int value;
  final String label;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final display = value.toString().padLeft(2, '0');
    return Column(
      children: [
        _StepperButton(
          icon: ACUISvgIcons.arrowUp,
          semanticLabel: 'Increase $label',
          onTap: onIncrement,
        ),
        Semantics(
          label: label,
          value: display,
          child: Container(
            width: 64,
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.symmetric(vertical: ACUISpacing.sm),
            decoration: BoxDecoration(
              color: theme.secondaryBackgroundColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.borderColor, width: 2),
            ),
            child: Center(
              child: ExcludeSemantics(
                child: Text(
                  display,
                  style: ACUITextStyles.displaySmall.copyWith(
                    fontWeight: FontWeight.w900,
                    color: theme.bodyTextColor,
                  ),
                ),
              ),
            ),
          ),
        ),
        _StepperButton(
          icon: ACUISvgIcons.arrowDown,
          semanticLabel: 'Decrease $label',
          onTap: onDecrement,
        ),
      ],
    );
  }
}

class _StepperButton extends StatefulWidget {
  const _StepperButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final String icon;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  State<_StepperButton> createState() => _StepperButtonState();
}

class _StepperButtonState extends State<_StepperButton> {
  bool _hovered = false;
  bool _focused = false;

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      widget.onTap();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final background = _hovered
        ? theme.primaryColor.withValues(alpha: 0.20)
        : theme.primaryBackgroundColor;
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: ACUIAnimations.fast,
              curve: ACUIAnimations.standard,
              width: 34,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(999),
                border: _focused
                    ? Border.all(color: theme.focusColor, width: 2)
                    : null,
              ),
              child: ACUISvgIcon(
                widget.icon,
                size: 16,
                color: theme.primaryColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PeriodToggle extends StatefulWidget {
  const _PeriodToggle({required this.isAm, required this.onTap});

  final bool isAm;
  final VoidCallback onTap;

  @override
  State<_PeriodToggle> createState() => _PeriodToggleState();
}

class _PeriodToggleState extends State<_PeriodToggle> {
  bool _hovered = false;
  bool _focused = false;

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      widget.onTap();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final label = widget.isAm ? 'AM' : 'PM';
    return Semantics(
      button: true,
      label: 'Toggle AM/PM',
      value: label,
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: ACUIAnimations.fast,
              curve: ACUIAnimations.standard,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: ACUISpacing.md,
              ),
              decoration: BoxDecoration(
                color: _hovered ? theme.primaryHoverColor : theme.primaryColor,
                borderRadius: BorderRadius.circular(999),
                border: _focused
                    ? Border.all(color: theme.focusColor, width: 2)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: theme.primaryActiveColor,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ExcludeSemantics(
                child: Text(
                  label,
                  style: ACUITextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ACUIReferenceColors.white,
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
