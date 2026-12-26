import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_shadows.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';

/// Shows a notification-styled snackbar overlay for [duration].
void showACUISnackbar({
  required BuildContext context,
  required String message,
  Duration duration = const Duration(seconds: 3),
  Color? backgroundColor,
  Color? textColor,
  Widget? action,
}) {
  ACUISounds.play(context, ACUISound.open);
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
  Future<void>.delayed(duration, overlayEntry.remove);
}

/// A snackbar in the cream notification-card style.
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
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: ACUIAnimations.normal,
  );
  late final Animation<Offset> _slideAnimation =
      Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: ACUIAnimations.standard),
      );

  @override
  void initState() {
    super.initState();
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
    final background = widget.backgroundColor ?? theme.contentColor;
    final foreground = widget.textColor ?? theme.bodyTextColor;
    return Positioned(
      bottom: 24,
      left: 16,
      right: 16,
      child: Semantics(
        liveRegion: true,
        container: true,
        label: widget.message,
        child: FadeTransition(
          opacity: _controller,
          child: SlideTransition(
            position: _slideAnimation,
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 384),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(
                    ACUIBorderRadius.notification,
                  ),
                  border: Border.all(color: theme.borderColor, width: 2),
                  boxShadow: ACUIShadows.notification,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: ExcludeSemantics(
                        child: Text(
                          widget.message,
                          style: ACUITextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: foreground,
                          ),
                        ),
                      ),
                    ),
                    if (widget.action != null) ...[
                      const SizedBox(width: 12),
                      widget.action!,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
