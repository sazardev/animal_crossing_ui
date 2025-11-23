import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// A reaction item for the wheel
class ACUIReaction {
  const ACUIReaction({required this.id, required this.emoji, this.label});

  final String id;
  final String emoji;
  final String? label;
}

/// A reaction wheel widget with Animal Crossing style - circular reaction picker! 😊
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
              color: theme.surfaceColor,
              shape: BoxShape.circle,
            ),
          ),
          // Reaction items
          ...List.generate(itemCount, (index) {
            final angle = (index * anglePerItem) - (math.pi / 2);
            final x = math.cos(angle) * radius;
            final y = math.sin(angle) * radius;

            return Transform.translate(
              offset: Offset(x, y),
              child: GestureDetector(
                onTap: () {
                  widget.onReactionSelected?.call(widget.reactions[index]);
                },
                child: MouseRegion(
                  onEnter: (_) => setState(() => _hoveredIndex = index),
                  onExit: (_) => setState(() => _hoveredIndex = null),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _hoveredIndex == index
                          ? theme.primaryColor
                          : theme.backgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        widget.reactions[index].emoji,
                        style: const TextStyle(fontSize: 28),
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
              child: Text(
                _hoveredIndex != null
                    ? widget.reactions[_hoveredIndex!].label ?? ''
                    : '😊',
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: theme.textColor,
                  fontSize: _hoveredIndex != null ? 12 : 24,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
