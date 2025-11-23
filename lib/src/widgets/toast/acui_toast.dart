import 'dart:async';
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Toast types for different contexts
enum ACUIToastType { success, error, warning, info }

/// Position where the toast appears
enum ACUIToastPosition { top, center, bottom }

/// A toast notification widget with Animal Crossing style - flat and friendly! 🍞
/// Shows temporary messages that appear and disappear automatically.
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
  final String? icon; // Emoji
  final Duration duration;
  final ACUIToastPosition position;
  final VoidCallback? onDismiss;

  @override
  State<ACUIToast> createState() => _ACUIToastState();
}

class _ACUIToastState extends State<ACUIToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Slide animation based on position
    final begin = _getSlideBegin();
    _slideAnimation = Tween<double>(
      begin: begin,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();

    // Auto dismiss after duration
    _dismissTimer = Timer(widget.duration, _dismiss);
  }

  double _getSlideBegin() {
    switch (widget.position) {
      case ACUIToastPosition.top:
        return -50.0;
      case ACUIToastPosition.center:
        return 0.0;
      case ACUIToastPosition.bottom:
        return 50.0;
    }
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() {
    _dismissTimer?.cancel();
    _controller.reverse().then((_) {
      widget.onDismiss?.call();
    });
  }

  Color _getBackgroundColor(BuildContext context) {
    final theme = ACUITheme.of(context);
    switch (widget.type) {
      case ACUIToastType.success:
        return const Color(0xFF9ACD7B); // Leaf green
      case ACUIToastType.error:
        return const Color(0xFFFF6B6B); // Coral red
      case ACUIToastType.warning:
        return const Color(0xFFFFB347); // Sunset orange
      case ACUIToastType.info:
        return theme.primaryColor;
    }
  }

  String _getDefaultIcon() {
    switch (widget.type) {
      case ACUIToastType.success:
        return '✓';
      case ACUIToastType.error:
        return '✕';
      case ACUIToastType.warning:
        return '⚠';
      case ACUIToastType.info:
        return 'ℹ';
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _getBackgroundColor(context);
    final textColor = const Color(0xFFFFFFFF); // White for contrast

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _slideAnimation.value),
          child: Opacity(opacity: _fadeAnimation.value, child: child),
        );
      },
      child: GestureDetector(
        onTap: _dismiss,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          margin: const EdgeInsets.symmetric(
            horizontal: ACUISpacing.md,
            vertical: ACUISpacing.sm,
          ),
          padding: const EdgeInsets.all(ACUISpacing.md),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: textColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.icon ?? _getDefaultIcon(),
                  style: ACUITextStyles.titleLarge.copyWith(
                    color: textColor,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: ACUISpacing.sm),
              // Message
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.title != null) ...[
                      Text(
                        widget.title!,
                        style: ACUITextStyles.titleMedium.copyWith(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xxs),
                    ],
                    Text(
                      widget.message,
                      style: ACUITextStyles.bodyMedium.copyWith(
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Global toast controller - shows toasts anywhere in your app! 🎯
class ACUIToastController {
  ACUIToastController._();

  static final ACUIToastController _instance = ACUIToastController._();
  static ACUIToastController get instance => _instance;

  final List<OverlayEntry> _overlays = [];
  BuildContext? _context;

  /// Initialize the toast controller with the app context
  void init(BuildContext context) {
    _context = context;
  }

  /// Show a success toast ✓
  void showSuccess(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.success,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  /// Show an error toast ✕
  void showError(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.error,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  /// Show a warning toast ⚠
  void showWarning(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.warning,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  /// Show an info toast ℹ
  void showInfo(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.info,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  /// Show a custom toast
  void _showToast({
    required String message,
    required ACUIToastType type,
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    if (_context == null) {
      // ignore: avoid_print
      print('ACUIToastController not initialized. Call init() first.');
      return;
    }

    final overlay = Overlay.of(_context!);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => _ToastOverlay(
        position: position,
        child: ACUIToast(
          message: message,
          type: type,
          title: title,
          icon: icon,
          duration: duration ?? const Duration(seconds: 3),
          position: position,
          onDismiss: () {
            overlayEntry.remove();
            _overlays.remove(overlayEntry);
          },
        ),
      ),
    );

    _overlays.add(overlayEntry);
    overlay.insert(overlayEntry);
  }

  /// Clear all toasts
  void clearAll() {
    for (final overlay in _overlays) {
      overlay.remove();
    }
    _overlays.clear();
  }
}

/// Overlay wrapper for positioning toasts
class _ToastOverlay extends StatelessWidget {
  const _ToastOverlay({required this.position, required this.child});

  final ACUIToastPosition position;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final alignment = _getAlignment();

    return Positioned.fill(
      child: IgnorePointer(
        ignoring: false,
        child: Align(alignment: alignment, child: child),
      ),
    );
  }

  Alignment _getAlignment() {
    switch (position) {
      case ACUIToastPosition.top:
        return Alignment.topCenter;
      case ACUIToastPosition.center:
        return Alignment.center;
      case ACUIToastPosition.bottom:
        return Alignment.bottomCenter;
    }
  }
}
