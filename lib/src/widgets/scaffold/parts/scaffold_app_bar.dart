part of '../acui_scaffold.dart';

/// Builds the scaffold app bar (custom, provided or default with drawer menu).
Widget buildScaffoldAppBar({
  required ACUIScaffold widget,
  required ACUIThemeData theme,
  required VoidCallback onToggleDrawer,
}) {
  if (widget.appBar != null) return widget.appBar!;
  final background = theme.backgroundColor;
  final menuColor = acuiForegroundOn(
    background,
    light: ACUIReferenceColors.white,
  );
  return ACUIAppBar(
    leading:
        widget.leading ??
        (widget.drawer != null
            ? _ScaffoldMenuButton(
                color: menuColor,
                onTap: onToggleDrawer,
              )
            : null),
    title: widget.title != null ? Text(widget.title!) : null,
    actions: widget.actions,
    backgroundColor: background,
  );
}

class _ScaffoldMenuButton extends StatefulWidget {
  const _ScaffoldMenuButton({required this.color, required this.onTap});

  final Color color;
  final VoidCallback onTap;

  @override
  State<_ScaffoldMenuButton> createState() => _ScaffoldMenuButtonState();
}

class _ScaffoldMenuButtonState extends State<_ScaffoldMenuButton> {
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
    return Semantics(
      button: true,
      label: 'Open navigation menu',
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
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _hovered
                    ? widget.color.withValues(alpha: 0.12)
                    : ACUIReferenceColors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: _focused
                    ? Border.all(color: widget.color, width: 2)
                    : null,
              ),
              child: CustomPaint(
                size: const Size(18, 14),
                painter: _MenuGlyphPainter(color: widget.color),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuGlyphPainter extends CustomPainter {
  const _MenuGlyphPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    for (final fraction in [0.12, 0.5, 0.88]) {
      canvas.drawLine(
        Offset(0, size.height * fraction),
        Offset(size.width, size.height * fraction),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_MenuGlyphPainter oldDelegate) =>
      oldDelegate.color != color;
}
