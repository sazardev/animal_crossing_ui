import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A tooltip widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUITooltip extends StatefulWidget {
  const ACUITooltip({
    required this.message,
    required this.child,
    this.backgroundColor,
    this.textColor,
    this.waitDuration = const Duration(milliseconds: 500),
    super.key,
  });

  final String message;
  final Widget child;
  final Color? backgroundColor;
  final Color? textColor;
  final Duration waitDuration;

  @override
  State<ACUITooltip> createState() => _ACUITooltipState();
}

class _ACUITooltipState extends State<ACUITooltip> {
  bool _isVisible = false;

  void _showTooltip() {
    setState(() => _isVisible = true);
  }

  void _hideTooltip() {
    setState(() => _isVisible = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.textColor.withOpacity(0.9);
    final effectiveTextColor = widget.textColor ?? theme.surfaceColor;

    return MouseRegion(
      onEnter: (_) => _showTooltip(),
      onExit: (_) => _hideTooltip(),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          widget.child,
          if (_isVisible)
            Positioned(
              bottom: -8,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ACUISpacing.sm,
                    vertical: ACUISpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: effectiveBackgroundColor,
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                  ),
                  child: Text(
                    widget.message,
                    style: ACUITextStyles.labelSmall.copyWith(
                      color: effectiveTextColor,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
