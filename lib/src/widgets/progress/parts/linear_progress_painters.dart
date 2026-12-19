part of '../acui_linear_progress.dart';

class _ProgressFillPainter extends CustomPainter {
  const _ProgressFillPainter({required this.colors});

  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(size.height / 2),
    );
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: colors,
      stops: colors.length == 3 ? const [0, 0.6, 1] : null,
    );
    canvas.drawRRect(
      rrect,
      Paint()..shader = gradient.createShader(Offset.zero & size),
    );
    canvas.save();
    canvas.clipRRect(rrect);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * 0.18),
      Paint()..color = ACUIReferenceColors.progressHighlight,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ProgressFillPainter oldDelegate) =>
      oldDelegate.colors != colors;
}

class _IndeterminateFill extends StatefulWidget {
  const _IndeterminateFill({required this.colors});

  final List<Color> colors;

  @override
  State<_IndeterminateFill> createState() => _IndeterminateFillState();
}

class _IndeterminateFillState extends State<_IndeterminateFill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final barWidth = maxWidth * 0.34;
            final left = (maxWidth + barWidth) * _controller.value - barWidth;
            return Stack(
              children: [
                Positioned(
                  left: left,
                  top: 0,
                  bottom: 0,
                  width: barWidth,
                  child: CustomPaint(
                    painter: _ProgressFillPainter(colors: widget.colors),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
