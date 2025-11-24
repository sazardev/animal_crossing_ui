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

/// Brief colored notifications that auto-dismiss, like daily announcements.
///
/// ## What it does
///
/// Shows temporary toast notification with icon, optional title, message, and
/// type-based color (success/error/warning/info). Auto-dismisses after duration.
/// Slide+fade animation from position edge. Tap to dismiss early. Global
/// controller (ACUIToastController) for showing toasts from anywhere without
/// passing context around. Stacks multiple toasts vertically.
///
/// ## Contract
///
/// **ACUIToast** widget:
/// - **message**: Toast text (required)
/// - **type**: ACUIToastType enum (success/error/warning/info, defaults to info)
/// - **title**: Optional bold title above message
/// - **icon**: Custom emoji icon (uses default based on type if not provided)
/// - **duration**: How long to show (defaults to 3 seconds)
/// - **position**: ACUIToastPosition enum (top/center/bottom, defaults to bottom)
/// - **onDismiss**: Callback when toast dismissed
///
/// **ACUIToastController** singleton:
/// - **init(context)**: Initialize with app context (call once in main app)
/// - **showSuccess(message, ...)**: Show success toast (green, ✓)
/// - **showError(message, ...)**: Show error toast (red, ✕)
/// - **showWarning(message, ...)**: Show warning toast (orange, ⚠)
/// - **showInfo(message, ...)**: Show info toast (primary color, ℹ)
/// - **clearAll()**: Remove all active toasts
///
/// Visual specs:
/// - Max width: 400px
/// - Border radius: ACUIBorderRadius.lg
/// - Icon: 32x32px circle with 20% white background
/// - Animation: 300ms slide + fade (easeOut/easeIn)
/// - Colors: Success=#9ACD7B (leaf green), Error=#FF6B6B (coral), Warning=#FFB347 (orange), Info=primary
/// - Text color: White for contrast
/// - Tap anywhere on toast to dismiss early
///
/// ## Quick start
///
/// ```dart
/// // Initialize in main app (required for controller)
/// void main() {
///   runApp(MyApp());
/// }
///
/// class MyApp extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return ACUIApp(
///       builder: (context) {
///         // Initialize toast controller
///         ACUIToastController.instance.init(context);
///         return HomePage();
///       },
///     );
///   }
/// }
///
/// // Show success toast
/// ACUIToastController.instance.showSuccess('Item saved!');
///
/// // Show error toast
/// ACUIToastController.instance.showError('Failed to load data');
///
/// // Show warning toast
/// ACUIToastController.instance.showWarning('Low battery');
///
/// // Show info toast
/// ACUIToastController.instance.showInfo('New update available');
///
/// // With title
/// ACUIToastController.instance.showSuccess(
///   'Changes saved successfully',
///   title: 'Success',
/// );
///
/// // Custom duration and position
/// ACUIToastController.instance.showError(
///   'Connection timeout',
///   duration: Duration(seconds: 5),
///   position: ACUIToastPosition.top,
/// );
/// ```
///
/// ## Developer tips
///
/// **Initialization**: Must call init() once with context before using controller:
/// ```dart
/// // In main app widget
/// @override
/// void initState() {
///   super.initState();
///   WidgetsBinding.instance.addPostFrameCallback((_) {
///     ACUIToastController.instance.init(context);
///   });
/// }
/// ```
///
/// **Global access**: Controller is singleton, access from anywhere:
/// ```dart
/// // No context needed after init
/// void onSave() {
///   saveData();
///   ACUIToastController.instance.showSuccess('Saved!');
/// }
/// ```
///
/// **Multiple toasts**: Toasts stack vertically. Each maintains its own timer.
/// To prevent spam, consider debouncing:
/// ```dart
/// Timer? _toastDebounce;
///
/// void showDebouncedToast(String message) {
///   _toastDebounce?.cancel();
///   _toastDebounce = Timer(Duration(milliseconds: 300), () {
///     ACUIToastController.instance.showInfo(message);
///   });
/// }
/// ```
///
/// **Clear all**: Remove all toasts programmatically:
/// ```dart
/// ACUIToastController.instance.clearAll();
/// ```
///
/// **Custom icons**: Use emoji or Unicode symbols:
/// ```dart
/// ACUIToastController.instance.showSuccess(
///   'Achievement unlocked!',
///   icon: '�',
/// );
/// ```
///
/// **Tap to dismiss**: Toasts dismiss when tapped. This is built-in behavior,
/// users can dismiss early if they've read the message.
///
/// **Position strategy**:
/// - **bottom**: Default, good for general notifications (doesn't block content)
/// - **top**: Good for important warnings (more visible)
/// - **center**: Good for critical alerts (blocks content, forces attention)
///
/// **Type colors**: Each type has semantic color:
/// - Success: Leaf green (#9ACD7B) - natural, positive
/// - Error: Coral red (#FF6B6B) - urgent, attention
/// - Warning: Orange (#FFB347) - caution, alert
/// - Info: Theme primary color - neutral, informative
///
/// ## Common patterns
///
/// **Form validation success**:
/// ```dart
/// Future<void> submitForm() async {
///   if (!validateForm()) return;
///
///   try {
///     await api.submit(formData);
///     ACUIToastController.instance.showSuccess(
///       'Form submitted successfully!',
///       title: 'Success',
///     );
///     Navigator.pop(context);
///   } catch (e) {
///     ACUIToastController.instance.showError(
///       'Failed to submit: $e',
///       title: 'Error',
///     );
///   }
/// }
/// ```
///
/// **Network status changes**:
/// ```dart
/// class NetworkListener {
///   void init() {
///     connectivity.onStatusChange.listen((status) {
///       if (status == ConnectivityStatus.disconnected) {
///         ACUIToastController.instance.showError(
///           'No internet connection',
///           icon: '📡',
///           duration: Duration(seconds: 10),
///           position: ACUIToastPosition.top,
///         );
///       } else {
///         ACUIToastController.instance.showSuccess(
///           'Connected',
///           duration: Duration(seconds: 2),
///         );
///       }
///     });
///   }
/// }
/// ```
///
/// **Copy confirmation**:
/// ```dart
/// void copyToClipboard(String text) {
///   Clipboard.setData(ClipboardData(text: text));
///   ACUIToastController.instance.showSuccess(
///     'Copied to clipboard',
///     icon: '📋',
///     duration: Duration(seconds: 2),
///   );
/// }
/// ```
///
/// **Progress milestones**:
/// ```dart
/// void onMilestoneReached(String milestone) {
///   ACUIToastController.instance.showSuccess(
///     milestone,
///     title: 'Achievement',
///     icon: '🌟',
///     duration: Duration(seconds: 4),
///     position: ACUIToastPosition.center,
///   );
/// }
/// ```
///
/// **Warning before action**:
/// ```dart
/// void warnLowStorage() {
///   ACUIToastController.instance.showWarning(
///     'Storage space is running low',
///     title: 'Warning',
///     duration: Duration(seconds: 5),
///     position: ACUIToastPosition.top,
///   );
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIApp**: Initialize controller in builder
/// - **Overlay**: Uses overlay system for display
/// - **Navigator**: Show toasts after navigation
///
/// Common flows:
/// - Save action → Success toast
/// - API error → Error toast
/// - Network change → Info/error toast
/// - Copy action → Success toast
///
/// ## Platform notes
///
/// - Uses Overlay system (requires initialization with context)
/// - AnimationController for slide + fade (300ms)
/// - Max width 400px, wraps to content
/// - Position: top/center/bottom with Alignment
/// - Auto-dismisses after duration
/// - Tap gesture for early dismissal
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Multiple toasts stack naturally
///
/// See also: [ACUISnackbar], [ACUIBanner], [ACUIAlert]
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
                  color: textColor.withValues(alpha: 0.2),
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
