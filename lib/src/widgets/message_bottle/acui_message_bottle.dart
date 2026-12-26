import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// A message-in-a-bottle card with painted bottle/message artwork instead of
/// emoji; tap to open (or fire [onOpen]) and read the note inside.
class ACUIMessageBottle extends StatefulWidget {
  const ACUIMessageBottle({
    required this.message,
    this.author,
    this.isOpened = false,
    this.onOpen,
    super.key,
  });

  final String message;
  final String? author;
  final bool isOpened;
  final VoidCallback? onOpen;

  @override
  State<ACUIMessageBottle> createState() => _ACUIMessageBottleState();
}

class _ACUIMessageBottleState extends State<ACUIMessageBottle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: ACUIAnimations.panel,
    vsync: this,
  );
  late final Animation<double> _scaleAnimation =
      Tween<double>(
        begin: 1.0,
        end: 0.96,
      ).animate(
        CurvedAnimation(parent: _controller, curve: ACUIAnimations.standard),
      );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.isOpened) return;
    ACUISounds.play(context, ACUISound.open);
    widget.onOpen?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);
    final cardWidth = ACUIResponsive.value<double>(
      context: context,
      mobile: double.infinity,
      tablet: 280.0,
      desktop: 300.0,
    );
    final accent = widget.isOpened ? theme.bodyTextColor : theme.primaryColor;

    return Semantics(
      container: true,
      button: !widget.isOpened && widget.onOpen != null,
      label: widget.isOpened
          ? 'Message in a bottle${widget.author != null ? ' from ${widget.author}' : ''}. ${widget.message}'
          : 'Message in a bottle. Tap to open',
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => _controller.forward(),
          onTapUp: (_) {
            _controller.reverse();
            _handleTap();
          },
          onTapCancel: () => _controller.reverse(),
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              constraints: BoxConstraints(maxWidth: cardWidth),
              padding: EdgeInsets.all(
                isMobile ? ACUISpacing.md : ACUISpacing.lg,
              ),
              decoration: BoxDecoration(
                color: theme.contentColor,
                borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
                border: Border.all(color: theme.borderLightColor, width: 1.5),
              ),
              child: widget.isOpened
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomPaint(
                              size: const Size(24, 24),
                              painter: _NoteGlyphPainter(color: accent),
                            ),
                            const SizedBox(width: ACUISpacing.sm),
                            Expanded(
                              child: Text(
                                'Message in a Bottle',
                                style:
                                    (isMobile
                                            ? ACUITextStyles.bodyMedium
                                            : ACUITextStyles.bodyLarge)
                                        .copyWith(
                                          color: theme.textColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: isMobile ? ACUISpacing.sm : ACUISpacing.md,
                        ),
                        Container(
                          padding: const EdgeInsets.all(ACUISpacing.md),
                          decoration: BoxDecoration(
                            color: theme.backgroundColor,
                            borderRadius: BorderRadius.circular(
                              ACUIBorderRadius.md,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.message,
                                style: ACUITextStyles.bodyMedium.copyWith(
                                  color: theme.bodyTextColor,
                                ),
                              ),
                              if (widget.author != null) ...[
                                const SizedBox(height: ACUISpacing.sm),
                                Text(
                                  '- ${widget.author}',
                                  style: ACUITextStyles.bodySmall.copyWith(
                                    color: theme.textMutedColor,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: isMobile ? 70.0 : 80.0,
                          height: isMobile ? 70.0 : 80.0,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: theme.primaryBackgroundColor,
                            shape: BoxShape.circle,
                          ),
                          child: CustomPaint(
                            size: Size.square(isMobile ? 38.0 : 44.0),
                            painter: _BottleGlyphPainter(
                              color: theme.primaryColor,
                              accent: theme.primaryActiveColor,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: isMobile ? ACUISpacing.sm : ACUISpacing.md,
                        ),
                        Text(
                          'Message Bottle',
                          style:
                              (isMobile
                                      ? ACUITextStyles.bodyMedium
                                      : ACUITextStyles.bodyLarge)
                                  .copyWith(
                                    color: theme.textColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: ACUISpacing.xs),
                        Text(
                          'Tap to open',
                          style: ACUITextStyles.bodySmall.copyWith(
                            color: theme.textMutedColor,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottleGlyphPainter extends CustomPainter {
  const _BottleGlyphPainter({required this.color, required this.accent});

  final Color color;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    // Cork
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.39, h * 0.06, w * 0.22, h * 0.14),
        const Radius.circular(3),
      ),
      Paint()..color = accent,
    );
    // Neck + body
    final body = Path()
      ..moveTo(w * 0.4, h * 0.2)
      ..lineTo(w * 0.4, h * 0.38)
      ..quadraticBezierTo(w * 0.24, h * 0.46, w * 0.24, h * 0.62)
      ..lineTo(w * 0.24, h * 0.84)
      ..quadraticBezierTo(w * 0.24, h * 0.94, w * 0.36, h * 0.94)
      ..lineTo(w * 0.64, h * 0.94)
      ..quadraticBezierTo(w * 0.76, h * 0.94, w * 0.76, h * 0.84)
      ..lineTo(w * 0.76, h * 0.62)
      ..quadraticBezierTo(w * 0.76, h * 0.46, w * 0.6, h * 0.38)
      ..lineTo(w * 0.6, h * 0.2);
    canvas.drawPath(body, stroke);
    // Message scroll inside
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.55, w * 0.28, h * 0.22),
        const Radius.circular(3),
      ),
      Paint()..color = color.withValues(alpha: 0.35),
    );
    canvas.drawLine(
      Offset(w * 0.4, h * 0.62),
      Offset(w * 0.6, h * 0.62),
      stroke..strokeWidth = 1.6,
    );
    canvas.drawLine(
      Offset(w * 0.4, h * 0.69),
      Offset(w * 0.54, h * 0.69),
      stroke,
    );
  }

  @override
  bool shouldRepaint(_BottleGlyphPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.accent != accent;
}

class _NoteGlyphPainter extends CustomPainter {
  const _NoteGlyphPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, h * 0.1, w * 0.6, h * 0.8),
        const Radius.circular(4),
      ),
      stroke,
    );
    canvas.drawLine(
      Offset(w * 0.34, h * 0.38),
      Offset(w * 0.66, h * 0.38),
      stroke,
    );
    canvas.drawLine(
      Offset(w * 0.34, h * 0.56),
      Offset(w * 0.58, h * 0.56),
      stroke,
    );
  }

  @override
  bool shouldRepaint(_NoteGlyphPainter oldDelegate) =>
      oldDelegate.color != color;
}
