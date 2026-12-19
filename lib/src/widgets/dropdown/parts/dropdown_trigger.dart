part of '../acui_dropdown.dart';

/// Resolved palette for dropdown trigger and menu.
class _DropdownColors {
  const _DropdownColors({
    required this.triggerBackground,
    required this.text,
    required this.placeholder,
    required this.icon,
    required this.border,
    required this.menuBackground,
  });

  final Color triggerBackground;
  final Color text;
  final Color placeholder;
  final Color icon;
  final Color border;
  final Color menuBackground;

  factory _DropdownColors.resolve({
    required ACUIDropdown<dynamic> widget,
    required ACUIThemeData theme,
    required bool isOpen,
    required bool hovered,
    required bool enabled,
  }) {
    final border = isOpen
        ? ACUIReferenceColors.selectBorder
        : (hovered && enabled
              ? ACUIReferenceColors.selectBorderHover
              : ACUIReferenceColors.selectBorder);
    return _DropdownColors(
      triggerBackground:
          widget.backgroundColor ??
          (theme.isDark
              ? theme.inputColor
              : ACUIReferenceColors.selectTriggerBackground),
      text: widget.textColor ?? ACUIColors.textBody,
      placeholder: ACUIReferenceColors.selectPlaceholder,
      icon:
          widget.iconColor ??
          (isOpen ? theme.primaryColor : ACUIReferenceColors.selectPlaceholder),
      border: border,
      menuBackground: theme.isDark
          ? ACUIReferenceColors.selectMenuBackgroundDark
          : ACUIReferenceColors.selectMenuBackground,
    );
  }
}

/// Trigger button of [ACUIDropdown] (white surface, 12px radius, rotating
/// caret). Intrinsic width when placed under unbounded constraints.
class _DropdownTrigger extends StatelessWidget {
  const _DropdownTrigger({
    required this.child,
    required this.colors,
    required this.isOpen,
    required this.enabled,
    required this.padding,
    required this.onTap,
  });

  final Widget child;
  final _DropdownColors colors;
  final bool isOpen;
  final bool enabled;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _DropdownTriggerSurface(
      colors: colors,
      isOpen: isOpen,
      enabled: enabled,
      padding: padding,
      onTap: onTap,
      child: child,
    );
  }
}

class _DropdownTriggerSurface extends StatefulWidget {
  const _DropdownTriggerSurface({
    required this.colors,
    required this.isOpen,
    required this.enabled,
    required this.padding,
    required this.onTap,
    required this.child,
  });

  final _DropdownColors colors;
  final bool isOpen;
  final bool enabled;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Widget child;

  @override
  State<_DropdownTriggerSurface> createState() =>
      _DropdownTriggerSurfaceState();
}

class _DropdownTriggerSurfaceState extends State<_DropdownTriggerSurface> {
  bool _focused = false;

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !widget.enabled) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space ||
        event.logicalKey == LogicalKeyboardKey.arrowDown) {
      widget.onTap?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    Widget surface = LayoutBuilder(
      builder: (context, constraints) {
        final bounded = constraints.hasBoundedWidth;
        final valueWidget = bounded
            ? Flexible(child: widget.child)
            : ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 220),
                child: widget.child,
              );
        return ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: 140,
            maxWidth: bounded ? constraints.maxWidth : 260,
          ),
          child: AnimatedContainer(
            duration: ACUIAnimations.fast,
            curve: ACUIAnimations.standard,
            padding: widget.padding,
            decoration: BoxDecoration(
              color: widget.colors.triggerBackground,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.dropdown),
              border: Border.all(color: widget.colors.border, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                valueWidget,
                const SizedBox(width: 8),
                _DropdownCaret(
                  color: widget.colors.icon,
                  isOpen: widget.isOpen,
                ),
              ],
            ),
          ),
        );
      },
    );
    if (_focused && widget.enabled) {
      surface = CustomPaint(
        foregroundPainter: _DropdownFocusRing(color: theme.primaryColor),
        child: surface,
      );
    }
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: widget.enabled,
        child: Focus(
          canRequestFocus: widget.enabled,
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: _handleKey,
          child: MouseRegion(
            cursor: widget.enabled
                ? SystemMouseCursors.click
                : SystemMouseCursors.forbidden,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              child: Opacity(
                opacity: widget.enabled ? 1 : 0.5,
                child: surface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DropdownFocusRing extends CustomPainter {
  const _DropdownFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-3, -3, size.width + 6, size.height + 6),
      const Radius.circular(ACUIBorderRadius.dropdown + 3),
    );
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_DropdownFocusRing oldDelegate) =>
      oldDelegate.color != color;
}

class _DropdownCaret extends StatelessWidget {
  const _DropdownCaret({required this.color, required this.isOpen});

  final Color color;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: isOpen ? 0.5 : 0),
      duration: const Duration(milliseconds: 200),
      curve: ACUIAnimations.standard,
      builder: (context, turns, _) {
        return CustomPaint(
          size: const Size(16, 16),
          painter: ACUICaretPainter(
            color: color,
            strokeWidth: 2.2,
            progress: turns,
          ),
        );
      },
    );
  }
}
