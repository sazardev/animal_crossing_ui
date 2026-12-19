part of '../acui_dialog_box.dart';

class _DialogNameRibbon extends StatelessWidget {
  const _DialogNameRibbon({required this.character, required this.colors});

  final String character;
  final _DialogBoxColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: colors.ribbon,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: colors.border, width: 2.5),
      ),
      child: Text(
        character,
        style: ACUITextStyles.titleSmall.copyWith(
          fontWeight: FontWeight.w700,
          height: 1.1,
          color: colors.ribbonText,
        ),
      ),
    );
  }
}

class _DialogContinueIndicator extends StatefulWidget {
  const _DialogContinueIndicator({required this.complete});

  final bool complete;

  @override
  State<_DialogContinueIndicator> createState() =>
      _DialogContinueIndicatorState();
}

class _DialogContinueIndicatorState extends State<_DialogContinueIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Transform.translate(
          offset: Offset(0, _controller.value * 3),
          child: CustomPaint(
            size: const Size(14, 10),
            painter: _ContinueArrowPainter(
              color: theme.textColor.withValues(
                alpha: widget.complete ? 1 : 0.3,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ContinueArrowPainter extends CustomPainter {
  const _ContinueArrowPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_ContinueArrowPainter oldDelegate) =>
      oldDelegate.color != color;
}
