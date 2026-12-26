import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_motion.dart';
import '../common/acui_notice.dart';
import 'acui_toast_models.dart';

export 'acui_toast_controller.dart';
export 'acui_toast_models.dart';

part 'parts/toast_parts.dart';

/// Toast notification in the cream island notification-card style.
class ACUIToast extends StatefulWidget {
  const ACUIToast({
    required this.message,
    this.type = ACUIToastType.info,
    this.title,
    this.icon,
    this.duration = const Duration(seconds: 3),
    this.position = ACUIToastPosition.bottom,
    this.onDismiss,
    super.key,
  });

  final String message;
  final ACUIToastType type;
  final String? title;
  final String? icon;
  final Duration duration;
  final ACUIToastPosition position;
  final VoidCallback? onDismiss;

  @override
  State<ACUIToast> createState() => _ACUIToastState();
}

class _ACUIToastState extends State<ACUIToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: ACUIAnimations.panel,
  );
  late final Animation<double> _slideAnimation;
  late final Animation<double> _fadeAnimation;
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();
    final begin = toastSlideBegin(widget.position);
    _slideAnimation = Tween<double>(
      begin: begin,
      end: 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
    _dismissTimer = Timer(widget.duration, _dismiss);
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() {
    _dismissTimer?.cancel();
    unawaited(_controller.reverse().then((_) => widget.onDismiss?.call()));
  }

  void _handleTap() {
    ACUISounds.play(context, ACUISound.tap);
    _dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _slideAnimation.value),
          child: Opacity(opacity: _fadeAnimation.value, child: child),
        );
      },
      child: Semantics(
        liveRegion: true,
        child: GestureDetector(
          onTap: _handleTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ACUISpacing.md,
              vertical: ACUISpacing.sm,
            ),
            child: ACUINoticeCard(
              tone: toastToneFor(widget.type),
              title: widget.title,
              message: widget.message,
              icon: widget.icon == null
                  ? null
                  : Text(
                      widget.icon!,
                      style: const TextStyle(fontSize: 16, height: 1),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
