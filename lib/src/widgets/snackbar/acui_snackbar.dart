import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_animations.dart';
import '../../utils/acui_border_radius.dart';

/// Shows a snackbar with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
void showACUISnackbar({
  required BuildContext context,
  required String message,
  Duration duration = const Duration(seconds: 3),
  Color? backgroundColor,
  Color? textColor,
  Widget? action,
}) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder: (context) => ACUISnackbar(
      message: message,
      backgroundColor: backgroundColor,
      textColor: textColor,
      action: action,
    ),
  );

  overlay.insert(overlayEntry);

  Future.delayed(duration, () {
    overlayEntry.remove();
  });
}

/// A snackbar widget with Animal Crossing style.
class ACUISnackbar extends StatefulWidget {
  const ACUISnackbar({
    required this.message,
    this.backgroundColor,
    this.textColor,
    this.action,
    super.key,
  });

  final String message;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? action;

  @override
  State<ACUISnackbar> createState() => _ACUISnackbarState();
}

class _ACUISnackbarState extends State<ACUISnackbar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: ACUIAnimations.normal,
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _controller, curve: ACUIAnimations.bounceIn),
        );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.textColor.withOpacity(0.9);
    final effectiveTextColor = widget.textColor ?? theme.surfaceColor;

    return Positioned(
      bottom: ACUISpacing.lg,
      left: ACUISpacing.md,
      right: ACUISpacing.md,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: const EdgeInsets.all(ACUISpacing.md),
          decoration: BoxDecoration(
            color: effectiveBackgroundColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.message,
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: effectiveTextColor,
                  ),
                ),
              ),
              if (widget.action != null) ...[
                const SizedBox(width: ACUISpacing.md),
                widget.action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
