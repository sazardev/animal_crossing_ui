part of '../acui_search_bar.dart';

class _SearchIconPainter extends CustomPainter {
  const _SearchIconPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final center = Offset(size.width * 0.43, size.height * 0.43);
    final radius = size.width * 0.29;
    canvas.drawCircle(center, radius, paint);
    canvas.drawLine(
      Offset(center.dx + radius * 0.72, center.dy + radius * 0.72),
      Offset(size.width * 0.9, size.height * 0.9),
      paint,
    );
  }

  @override
  bool shouldRepaint(_SearchIconPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _SearchClearButton extends StatefulWidget {
  const _SearchClearButton({
    required this.color,
    required this.hoverColor,
    required this.onTap,
  });

  final Color color;
  final Color hoverColor;
  final VoidCallback onTap;

  @override
  State<_SearchClearButton> createState() => _SearchClearButtonState();
}

class _SearchClearButtonState extends State<_SearchClearButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Clear search',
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
                ),
                child: ExcludeSemantics(
                  child: Text(
                    '×',
                    style: TextStyle(
                      fontFamily: ACUITextStyles.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1,
                      color: _hovered ? widget.hoverColor : widget.color,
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
