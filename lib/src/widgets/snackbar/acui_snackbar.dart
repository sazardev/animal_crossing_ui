import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_animations.dart';
import '../../utils/acui_border_radius.dart';

/// Brief notifications at the bottom of the screen, like Nook Phone alerts.
///
/// ## What it does
///
/// Shows temporary message at bottom of screen with slide-up animation.
/// Auto-dismisses after duration. Optional action widget (button/link).
/// Uses overlay system to appear above all content. Animates in with bounceIn
/// curve, positioned with margins. One-line function showACUISnackbar() handles
/// everything - no need to manage state.
///
/// ## Contract
///
/// **showACUISnackbar()** function:
/// - **context**: BuildContext (required)
/// - **message**: Text to display (required)
/// - **duration**: How long to show (defaults to 3 seconds)
/// - **backgroundColor**: Snackbar background (defaults to theme textColor at 90% opacity)
/// - **textColor**: Message text color (defaults to theme surfaceColor)
/// - **action**: Optional widget shown on right (button/link)
///
/// Visual specs:
/// - Position: Bottom of screen, ACUISpacing.lg from bottom, ACUISpacing.md from sides
/// - Animation: Slide up from bottom with ACUIAnimations.bounceIn curve
/// - Duration: ACUIAnimations.normal (200ms)
/// - Border radius: ACUIBorderRadius.md
/// - Padding: ACUISpacing.md all sides
/// - Auto-removes from overlay after duration
///
/// Implementation:
/// - Creates OverlayEntry with ACUISnackbar widget
/// - Inserts into Overlay.of(context)
/// - Uses Future.delayed to remove after duration
/// - SlideTransition animates Offset(0,1) to Offset.zero
/// - StatefulWidget manages AnimationController
///
/// ## Quick start
///
/// ```dart
/// // Basic notification
/// showACUISnackbar(
///   context: context,
///   message: 'Item added to inventory!',
/// )
///
/// // Custom duration
/// showACUISnackbar(
///   context: context,
///   message: 'Changes saved',
///   duration: Duration(seconds: 5),
/// )
///
/// // With action button
/// showACUISnackbar(
///   context: context,
///   message: 'Item removed',
///   action: GestureDetector(
///     onTap: () => undoRemove(),
///     child: Text(
///       'UNDO',
///       style: TextStyle(
///         color: ACUITheme.of(context).primaryColor,
///         fontWeight: FontWeight.bold,
///       ),
///     ),
///   ),
/// )
///
/// // Custom colors
/// showACUISnackbar(
///   context: context,
///   message: 'Error occurred',
///   backgroundColor: Colors.red,
///   textColor: Colors.white,
/// )
/// ```
///
/// ## Developer tips
///
/// **Overlay context**: The context must have an Overlay ancestor. This is
/// automatic in ACUIScaffold/MaterialApp/WidgetsApp. If using raw Navigator:
/// ```dart
/// Navigator(
///   onGenerateRoute: (settings) {
///     return PageRouteBuilder(
///       pageBuilder: (context, anim1, anim2) => MyPage(),
///     );
///   },
/// )
/// ```
///
/// **Multiple snackbars**: Currently, calling showACUISnackbar multiple times
/// will show multiple overlapping snackbars. For queue management, implement
/// your own queue system:
/// ```dart
/// class SnackbarQueue {
///   static final Queue<SnackbarData> _queue = Queue();
///   static bool _isShowing = false;
///
///   static void show(BuildContext context, String message) {
///     _queue.add(SnackbarData(context, message));
///     _showNext();
///   }
///
///   static void _showNext() {
///     if (_isShowing || _queue.isEmpty) return;
///     _isShowing = true;
///
///     final data = _queue.removeFirst();
///     showACUISnackbar(
///       context: data.context,
///       message: data.message,
///       duration: Duration(seconds: 3),
///     );
///
///     Future.delayed(Duration(seconds: 3), () {
///       _isShowing = false;
///       _showNext();
///     });
///   }
/// }
/// ```
///
/// **Action widget**: Any widget works for action. Common patterns:
/// - Text link (like "UNDO")
/// - ACUIButton with small variant
/// - IconButton
/// - Custom GestureDetector with Text
///
/// **Positioning**: Snackbar positioned at bottom center with fixed margins.
/// To customize positioning, copy ACUISnackbar widget and modify Positioned
/// values.
///
/// **Animation**: Uses bounceIn curve for playful feel (fits AC style). If you
/// want linear slide, change curve to Curves.easeOut in _ACUISnackbarState.
///
/// **Accessibility**: Message text uses bodyMedium style. Consider adding
/// semantics for screen readers:
/// ```dart
/// // In custom implementation
/// Semantics(
///   label: 'Notification: $message',
///   liveRegion: true,
///   child: ACUISnackbar(...),
/// )
/// ```
///
/// ## Common patterns
///
/// **Success notification**:
/// ```dart
/// void onSaveSuccess() {
///   showACUISnackbar(
///     context: context,
///     message: '✓ Changes saved successfully',
///     backgroundColor: Colors.green.shade700,
///     textColor: Colors.white,
///   );
/// }
/// ```
///
/// **Error with retry**:
/// ```dart
/// void onError(VoidCallback retry) {
///   showACUISnackbar(
///     context: context,
///     message: 'Failed to load data',
///     backgroundColor: Colors.red,
///     textColor: Colors.white,
///     duration: Duration(seconds: 5),
///     action: ACUIButton(
///       onPressed: retry,
///       variant: ACUIButtonVariant.text,
///       size: ACUIButtonSize.small,
///       child: Text('RETRY'),
///     ),
///   );
/// }
/// ```
///
/// **Undo delete**:
/// ```dart
/// void deleteItem(Item item) {
///   items.remove(item);
///   setState(() {});
///
///   showACUISnackbar(
///     context: context,
///     message: '${item.name} removed',
///     duration: Duration(seconds: 5),
///     action: GestureDetector(
///       onTap: () {
///         setState(() => items.add(item));
///       },
///       child: Text(
///         'UNDO',
///         style: TextStyle(
///           color: ACUITheme.of(context).primaryColor,
///           fontWeight: FontWeight.bold,
///         ),
///       ),
///     ),
///   );
/// }
/// ```
///
/// **Network status**:
/// ```dart
/// class NetworkListener extends StatefulWidget {
///   @override
///   State<NetworkListener> createState() => _NetworkListenerState();
/// }
///
/// class _NetworkListenerState extends State<NetworkListener> {
///   @override
///   void initState() {
///     super.initState();
///     connectivity.onStatusChange.listen((status) {
///       if (status == ConnectivityStatus.disconnected) {
///         showACUISnackbar(
///           context: context,
///           message: 'No internet connection',
///           backgroundColor: Colors.orange,
///           duration: Duration(seconds: 60),
///         );
///       } else {
///         showACUISnackbar(
///           context: context,
///           message: 'Connected',
///           backgroundColor: Colors.green,
///         );
///       }
///     });
///   }
/// }
/// ```
///
/// **Copy to clipboard confirmation**:
/// ```dart
/// void copyToClipboard(String text) {
///   Clipboard.setData(ClipboardData(text: text));
///   showACUISnackbar(
///     context: context,
///     message: 'Copied to clipboard',
///     duration: Duration(seconds: 2),
///   );
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIButton**: Action buttons in snackbar
/// - **GestureDetector**: Tap handlers for actions
/// - **ACUITheme**: Colors from theme
///
/// Common action widgets:
/// - Text with bold style
/// - ACUIButton (small, text variant)
/// - Custom styled links
///
/// ## Platform notes
///
/// - Uses Overlay system (requires Overlay ancestor)
/// - SlideTransition with bounceIn curve (200ms animation)
/// - Positioned at bottom with fixed margins
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Overlay automatically handles safe areas
/// - Multiple snackbars will overlap (implement queue if needed)
///
/// See also: [Overlay], [ACUIAlert], [ACUIToast], [ACUIBanner]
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
        widget.backgroundColor ?? theme.textColor.withValues(alpha: 0.9);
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
