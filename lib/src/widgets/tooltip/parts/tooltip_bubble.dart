part of '../acui_tooltip.dart';

class _TooltipBubble extends StatelessWidget {
  const _TooltipBubble({
    required this.animation,
    required this.geometry,
    required this.message,
    required this.background,
    required this.foreground,
    required this.borderColor,
    required this.bordered,
    required this.island,
    required this.maxWidth,
  });

  final Animation<double> animation;
  final _TooltipGeometry geometry;
  final String message;
  final Color background;
  final Color foreground;
  final Color borderColor;
  final bool bordered;
  final bool island;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: ACUIAnimations.standard,
    );
    final text = _TooltipText(
      message: message,
      foreground: foreground,
      island: island,
    );
    final bubble = island
        ? _IslandBubble(
            text: text,
            background: background,
            borderColor: borderColor,
            bordered: bordered,
            maxWidth: maxWidth,
          )
        : _RoundedBubble(
            text: text,
            background: background,
            borderColor: borderColor,
            bordered: bordered,
            maxWidth: maxWidth,
            geometry: geometry,
          );

    return AnimatedBuilder(
      animation: curved,
      builder: (context, child) {
        return Opacity(
          opacity: curved.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: geometry.slideBegin * (1 - curved.value) * 16,
            child: child,
          ),
        );
      },
      child: bubble,
    );
  }
}

class _TooltipText extends StatelessWidget {
  const _TooltipText({
    required this.message,
    required this.foreground,
    required this.island,
  });

  final String message;
  final Color foreground;
  final bool island;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      textAlign: island ? TextAlign.center : TextAlign.start,
      style: island
          ? ACUITextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.55,
              color: foreground,
            )
          : ACUITextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
              height: 1.5,
              letterSpacing: 0.12,
              color: foreground,
            ),
    );
  }
}

class _RoundedBubble extends StatelessWidget {
  const _RoundedBubble({
    required this.text,
    required this.background,
    required this.borderColor,
    required this.bordered,
    required this.maxWidth,
    required this.geometry,
  });

  final Widget text;
  final Color background;
  final Color borderColor;
  final bool bordered;
  final double maxWidth;
  final _TooltipGeometry geometry;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(ACUIBorderRadius.tooltip);
    final arrow = Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: background,
        border: bordered ? Border.all(color: borderColor, width: 2) : null,
      ),
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: ACUIShadows.md,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Align(
              alignment: geometry.arrowAlignment,
              child: Transform.translate(
                offset: geometry.arrowOffset,
                child: Transform.rotate(angle: math.pi / 4, child: arrow),
              ),
            ),
          ),
          Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: background,
              borderRadius: radius,
              border: bordered
                  ? Border.all(color: borderColor, width: 2)
                  : null,
            ),
            child: text,
          ),
        ],
      ),
    );
  }
}

class _IslandBubble extends StatelessWidget {
  const _IslandBubble({
    required this.text,
    required this.background,
    required this.borderColor,
    required this.bordered,
    required this.maxWidth,
  });

  final Widget text;
  final Color background;
  final Color borderColor;
  final bool bordered;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: math.max(maxWidth, 200)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: CustomPaint(
          painter: _IslandBubblePainter(
            fill: background,
            border: bordered ? borderColor : ACUIReferenceColors.transparent,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: text,
          ),
        ),
      ),
    );
  }
}

class _IslandBubblePainter extends CustomPainter {
  const _IslandBubblePainter({required this.fill, required this.border});

  final Color fill;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rect = Rect.fromLTWH(2, 2, size.width - 4, size.height - 4);
    final path = buildIslandBlobPath(rect.size).shift(rect.topLeft);

    canvas.drawPath(
      path.shift(const Offset(0, 3)),
      Paint()
        ..color = ACUIReferenceColors.tooltipShadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawPath(path, Paint()..color = fill);
    if (border.a > 0) {
      canvas.drawPath(
        path,
        Paint()
          ..color = border
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(_IslandBubblePainter oldDelegate) {
    return oldDelegate.fill != fill || oldDelegate.border != border;
  }
}
