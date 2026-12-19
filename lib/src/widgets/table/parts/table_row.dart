part of '../acui_table.dart';

class _IslandTableRow extends StatefulWidget {
  const _IslandTableRow({
    required this.backgroundColor,
    required this.showDivider,
    required this.dividerColor,
    required this.height,
    required this.onTap,
    required this.child,
  });

  final Color backgroundColor;
  final bool showDivider;
  final Color dividerColor;
  final double? height;
  final VoidCallback? onTap;
  final Widget child;

  @override
  State<_IslandTableRow> createState() => _IslandTableRowState();
}

class _IslandTableRowState extends State<_IslandTableRow> {
  bool _hovered = false;
  bool _focused = false;

  void _activate() => widget.onTap?.call();

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || widget.onTap == null) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _activate();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    Widget row = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      height: widget.height,
      decoration: BoxDecoration(
        color: _hovered
            ? ACUIReferenceColors.tableRowHover
            : widget.backgroundColor,
        borderRadius: _hovered ? BorderRadius.circular(30) : null,
      ),
      child: widget.child,
    );

    if (widget.showDivider && !_hovered) {
      row = CustomPaint(
        foregroundPainter: _TableRowDividerPainter(color: widget.dividerColor),
        child: row,
      );
    }
    if (_focused && widget.onTap != null) {
      row = CustomPaint(
        foregroundPainter: _TableRowFocusRing(color: widget.dividerColor),
        child: row,
      );
    }
    row = MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: row,
    );
    if (widget.onTap == null) {
      return MergeSemantics(child: row);
    }
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Focus(
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: _handleKey,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _activate,
            child: row,
          ),
        ),
      ),
    );
  }
}

class _TableRowDividerPainter extends CustomPainter {
  const _TableRowDividerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dash = 6.0;
    const gap = 6.0;
    const inset = 20.0;
    var x = inset;
    while (x < size.width - inset) {
      final end = (x + dash).clamp(0.0, size.width - inset);
      canvas.drawLine(
        Offset(x, size.height - 0.5),
        Offset(end, size.height - 0.5),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(_TableRowDividerPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _TableRowFocusRing extends CustomPainter {
  const _TableRowFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(2, 2, size.width - 4, size.height - 4),
        const Radius.circular(14),
      ),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_TableRowFocusRing oldDelegate) =>
      oldDelegate.color != color;
}
