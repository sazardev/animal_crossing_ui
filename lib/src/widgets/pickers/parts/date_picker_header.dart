part of '../acui_date_picker.dart';

class _MonthNavigator extends StatelessWidget {
  const _MonthNavigator({
    required this.label,
    required this.onPrevious,
    required this.onNext,
  });

  final String label;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _NavButton(
          icon: ACUISvgIcons.arrowLeft,
          semanticLabel: 'Previous month',
          onTap: onPrevious,
        ),
        Expanded(
          child: Semantics(
            header: true,
            child: Center(
              child: Text(
                label,
                style: ACUITextStyles.titleMedium.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: theme.bodyTextColor,
                ),
              ),
            ),
          ),
        ),
        _NavButton(
          icon: ACUISvgIcons.arrowRight,
          semanticLabel: 'Next month',
          onTap: onNext,
        ),
      ],
    );
  }
}

class _NavButton extends StatefulWidget {
  const _NavButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final String icon;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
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
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _hovered
                    ? theme.bodyTextColor.withValues(alpha: 0.10)
                    : ACUIReferenceColors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: _focused
                    ? Border.all(color: theme.focusColor, width: 2)
                    : null,
              ),
              child: ACUISvgIcon(
                widget.icon,
                size: 16,
                color: _hovered
                    ? theme.primaryColor
                    : ACUIReferenceColors.inputAffix,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WeekdayRow extends StatelessWidget {
  const _WeekdayRow();

  static const _days = ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'];

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final day in _days)
          SizedBox(
            width: 40,
            height: 28,
            child: Center(
              child: ExcludeSemantics(
                child: Text(
                  day,
                  style: ACUITextStyles.labelSmall.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: theme.textSecondaryColor,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
