part of '../acui_star_rating.dart';

class _StarItem extends StatefulWidget {
  const _StarItem({
    required this.size,
    required this.fill,
    required this.activeColor,
    required this.inactiveColor,
    required this.showFace,
    required this.faceColor,
    required this.animate,
    required this.pop,
    required this.onTapFraction,
    super.key,
  });

  final double size;
  final double fill;
  final Color activeColor;
  final Color inactiveColor;
  final bool showFace;
  final Color faceColor;
  final bool animate;
  final bool pop;
  final ValueChanged<double> onTapFraction;

  @override
  State<_StarItem> createState() => _StarItemState();
}

class _StarItemState extends State<_StarItem>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  bool _focused = false;
  late final AnimationController _popController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.32), weight: 40),
    TweenSequenceItem(
      tween: Tween(
        begin: 1.32,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 60,
    ),
  ]).animate(_popController);

  @override
  void didUpdateWidget(_StarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pop && !oldWidget.pop && widget.animate) {
      _popController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _popController.dispose();
    super.dispose();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !widget.animate) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      widget.onTapFraction(1.0);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    Widget star = AnimatedScale(
      duration: ACUIAnimations.fast,
      curve: ACUIAnimations.standard,
      scale: _hovered && widget.animate ? 1.06 : 1.0,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _scale,
          builder: (context, _) {
            return Transform.scale(
              scale: _scale.value,
              child: CustomPaint(
                painter: _IslandStarPainter(
                  fill: widget.fill,
                  activeColor: widget.activeColor,
                  inactiveColor: widget.inactiveColor,
                  showFace: widget.showFace,
                ),
              ),
            );
          },
        ),
      ),
    );
    if (_focused && widget.animate) {
      star = CustomPaint(
        foregroundPainter: _StarFocusRing(color: theme.focusColor),
        child: star,
      );
    }
    return Focus(
      canRequestFocus: widget.animate,
      onFocusChange: (focused) => setState(() => _focused = focused),
      onKeyEvent: _handleKey,
      child: MouseRegion(
        cursor: widget.animate
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: widget.animate
              ? (details) {
                  final fraction = (details.localPosition.dx / widget.size)
                      .clamp(0.0, 1.0);
                  widget.onTapFraction(fraction);
                }
              : null,
          child: star,
        ),
      ),
    );
  }
}

class _StarFocusRing extends CustomPainter {
  const _StarFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      size.center(Offset.zero),
      size.shortestSide * 0.52,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_StarFocusRing oldDelegate) => oldDelegate.color != color;
}
