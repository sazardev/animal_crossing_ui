part of '../acui_switch.dart';

/// Inner text of the switch track (e.g. ON/OFF), positioned away from handle.
class _SwitchInnerText extends StatelessWidget {
  const _SwitchInnerText({
    required this.text,
    required this.value,
    required this.isSmall,
  });

  final String text;
  final bool value;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();
    final edge = isSmall ? 6.0 : 8.0;
    final handleGap = isSmall ? 20.0 : 28.0;
    return ExcludeSemantics(
      child: Padding(
        padding: EdgeInsets.only(
          left: value ? edge : handleGap,
          right: value ? handleGap : edge,
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.clip,
            style: TextStyle(
              fontFamily: ACUITextStyles.fontFamily,
              fontSize: isSmall ? 9 : 11,
              fontWeight: FontWeight.w700,
              color: ACUIReferenceColors.white,
              height: 1,
              letterSpacing: 0.22,
              shadows: [
                Shadow(
                  color: ACUIReferenceColors.black.withValues(alpha: 0.10),
                  offset: const Offset(0, 1),
                  blurRadius: 1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Track inset top-shadow overlay.
class _SwitchInsetShadow extends StatelessWidget {
  const _SwitchInsetShadow({required this.tint});

  final Color tint;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [tint, tint.withValues(alpha: 0)],
            stops: const [0, 0.55],
          ),
        ),
      ),
    );
  }
}

class _SwitchFocusRing extends CustomPainter {
  const _SwitchFocusRing({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-3, -3, size.width + 6, size.height + 6),
      Radius.circular(radius + 3),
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
  bool shouldRepaint(_SwitchFocusRing oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

class _SwitchSpinnerPainter extends CustomPainter {
  const _SwitchSpinnerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawArc(
      Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
      -1.5708,
      4.7124,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_SwitchSpinnerPainter oldDelegate) =>
      oldDelegate.color != color;
}
