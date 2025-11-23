import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A message bottle widget with Animal Crossing style - wash ashore messages! 📜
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
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        if (!widget.isOpened) {
          widget.onOpen?.call();
        }
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: 280,
          padding: const EdgeInsets.all(ACUISpacing.lg),
          decoration: BoxDecoration(
            color: theme.surfaceColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          ),
          child: widget.isOpened
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('📜', style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: ACUISpacing.sm),
                        Expanded(
                          child: Text(
                            'Message in a Bottle',
                            style: ACUITextStyles.bodyLarge.copyWith(
                              color: theme.textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ACUISpacing.md),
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
                              color: theme.textColor,
                            ),
                          ),
                          if (widget.author != null) ...[
                            const SizedBox(height: ACUISpacing.sm),
                            Text(
                              '- ${widget.author}',
                              style: ACUITextStyles.bodySmall.copyWith(
                                color: theme.textColor.withOpacity(0.7),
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
                    // Bottle icon
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: const Color(0xFF87CEEB).withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text('🍾', style: const TextStyle(fontSize: 48)),
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.md),
                    Text(
                      'Message Bottle',
                      style: ACUITextStyles.bodyLarge.copyWith(
                        color: theme.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: ACUISpacing.xs),
                    Text(
                      'Tap to open',
                      style: ACUITextStyles.bodySmall.copyWith(
                        color: theme.textColor.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
