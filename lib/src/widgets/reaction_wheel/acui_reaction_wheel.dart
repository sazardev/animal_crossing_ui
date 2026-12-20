import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_text_styles.dart';

/// A reaction item for the wheel
class ACUIReaction {
  const ACUIReaction({required this.id, required this.emoji, this.label});

  final String id;
  final String emoji;
  final String? label;
}

/// A reaction wheel widget with Animal Crossing style: circular reaction
/// picker with painted center smiley and accessible reaction buttons.
class ACUIReactionWheel extends StatefulWidget {
  const ACUIReactionWheel({
    required this.reactions,
    this.onReactionSelected,
    this.size = 280,
    this.centerSize = 80,
    super.key,
  });

  final List<ACUIReaction> reactions;
  final ValueChanged<ACUIReaction>? onReactionSelected;
  final double size;
  final double centerSize;

  @override
  State<ACUIReactionWheel> createState() => _ACUIReactionWheelState();
}

class _ACUIReactionWheelState extends State<ACUIReactionWheel> {
  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final itemCount = widget.reactions.length;
    final anglePerItem = (2 * math.pi) / itemCount;
    final radius = (widget.size - widget.centerSize) / 2;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: theme.contentColor,
              shape: BoxShape.circle,
              border: Border.all(color: theme.borderLightColor, width: 2),
            ),
          ),
          // Reaction items
          ...List.generate(itemCount, (index) {
            final angle = (index * anglePerItem) - (math.pi / 2);
            final x = math.cos(angle) * radius;
            final y = math.sin(angle) * radius;

            final reaction = widget.reactions[index];
            return Transform.translate(
              offset: Offset(x, y),
              child: Semantics(
                button: true,
                label: reaction.label ?? reaction.id,
                child: GestureDetector(
                  onTap: () {
                    ACUISounds.play(context, ACUISound.reward);
                    widget.onReactionSelected?.call(reaction);
                  },
                  child: MouseRegion(
                    onEnter: (_) => setState(() => _hoveredIndex = index),
                    onExit: (_) => setState(() => _hoveredIndex = null),
                    child: AnimatedContainer(
                      duration: ACUIAnimations.fast,
                      curve: ACUIAnimations.standard,
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: _hoveredIndex == index
                            ? theme.primaryColor
                            : theme.backgroundColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.borderLightColor,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: ExcludeSemantics(
                          child: Text(
                            reaction.emoji,
                            style: const TextStyle(fontSize: 28),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
          // Center circle
          Container(
            width: widget.centerSize,
            height: widget.centerSize,
            decoration: BoxDecoration(
              color: theme.backgroundColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: _hoveredIndex != null
                  ? Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        widget.reactions[_hoveredIndex!].label ?? '',
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.textColor,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : CustomPaint(
                      size: Size.square(widget.centerSize * 0.5),
                      painter: _SmileyPainter(color: theme.primaryColor),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SmileyPainter extends CustomPainter {
  const _SmileyPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * 0.46;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, r, stroke);
    canvas.drawCircle(
      center + Offset(-r * 0.34, -r * 0.18),
      r * 0.09,
      Paint()..color = color,
    );
    canvas.drawCircle(
      center + Offset(r * 0.34, -r * 0.18),
      r * 0.09,
      Paint()..color = color,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center + Offset(0, r * 0.08), radius: r * 0.46),
      0.25,
      2.6,
      false,
      stroke,
    );
  }

  @override
  bool shouldRepaint(_SmileyPainter oldDelegate) => oldDelegate.color != color;
}
