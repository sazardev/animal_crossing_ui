import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Hover tooltips for helpful hints, like examining museum exhibits.
///
/// ## What it does
///
/// Shows a small text tooltip when user hovers over child widget. Uses MouseRegion
/// for hover detection (desktop/web). Tooltip appears centered below the child
/// with configurable colors and delay.
///
/// ## Contract
///
/// - **message**: Tooltip text to display (required)
/// - **child**: Widget to attach tooltip to (required)
/// - **backgroundColor**: Tooltip background (defaults to text color at 90% opacity)
/// - **textColor**: Tooltip text color (defaults to theme surface color)
/// - **waitDuration**: Delay before showing tooltip (defaults to 500ms)
///
/// Visual specs:
/// - Positioned 8px below child, horizontally centered
/// - Padding: sm horizontal, xxs vertical
/// - Border radius: ACUIBorderRadius.sm
/// - Text style: labelSmall
/// - Shows/hides instantly on hover (no fade animation)
///
/// ## Quick start
///
/// ```dart
/// // Basic tooltip
/// ACUITooltip(
///   message: 'Click to save',
///   child: ACUIButton(
///     label: 'Save',
///     onPressed: () {},
///   ),
/// )
///
/// // Icon with help text
/// ACUITooltip(
///   message: 'View user profile',
///   child: IconButton(
///     icon: Icon(Icons.person),
///     onPressed: () {},
///   ),
/// )
///
/// // Custom colors
/// ACUITooltip(
///   message: 'Delete permanently',
///   backgroundColor: theme.errorColor,
///   textColor: Colors.white,
///   child: Icon(Icons.delete, color: theme.errorColor),
/// )
///
/// // Longer wait time
/// ACUITooltip(
///   message: 'This is a detailed explanation',
///   waitDuration: Duration(milliseconds: 1000),
///   child: Icon(Icons.info_outline),
/// )
/// ```
///
/// ## Developer tips
///
/// **Desktop/web only**: MouseRegion only triggers on platforms with mouse input.
/// Tooltips won't show on touch-only mobile devices. For mobile, consider using
/// long-press gestures or info buttons instead.
///
/// **Accessibility**: Tooltips are visual only. Ensure critical information is
/// available through other means:
/// ```dart
/// Semantics(
///   label: 'Save button. Saves current changes',
///   child: ACUITooltip(
///     message: 'Save',
///     child: IconButton(...),
///   ),
/// )
/// ```
///
/// **Performance**: Tooltip uses Stack with Clip.none and setState on hover.
/// Efficient for individual tooltips but avoid wrapping every element in lists.
///
/// **Overflow**: Tooltip doesn't check viewport bounds. For edge cases, it may
/// render off-screen. Consider positioning logic for complex layouts.
///
/// **waitDuration**: Currently defined but not implemented in the code. Tooltip
/// shows immediately on hover. To add delay, wrap show/hide in Future.delayed:
/// ```dart
/// Timer? _timer;
/// void _showTooltip() {
///   _timer = Timer(widget.waitDuration, () {
///     setState(() => _isVisible = true);
///   });
/// }
/// void _hideTooltip() {
///   _timer?.cancel();
///   setState(() => _isVisible = false);
/// }
/// ```
///
/// ## Common patterns
///
/// **Icon button tooltips**:
/// ```dart
/// Row(
///   children: [
///     ACUITooltip(
///       message: 'Edit',
///       child: IconButton(
///         icon: Icon(Icons.edit),
///         onPressed: () {},
///       ),
///     ),
///     ACUITooltip(
///       message: 'Delete',
///       child: IconButton(
///         icon: Icon(Icons.delete),
///         onPressed: () {},
///       ),
///     ),
///     ACUITooltip(
///       message: 'Share',
///       child: IconButton(
///         icon: Icon(Icons.share),
///         onPressed: () {},
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Status indicators**:
/// ```dart
/// ACUITooltip(
///   message: user.isOnline
///     ? 'Online - Active now'
///     : 'Offline - Last seen ${formatDate(user.lastSeen)}',
///   child: ACUIBadge(
///     badgeColor: user.isOnline ? Colors.green : Colors.grey,
///     child: ACUIAvatar(image: NetworkImage(user.avatarUrl)),
///   ),
/// )
/// ```
///
/// **Form field help**:
/// ```dart
/// Row(
///   children: [
///     Expanded(
///       child: ACUITextField(
///         placeholder: 'Username',
///       ),
///     ),
///     SizedBox(width: ACUISpacing.sm),
///     ACUITooltip(
///       message: 'Username must be 3-20 characters',
///       child: Icon(Icons.help_outline, size: 20),
///     ),
///   ],
/// )
/// ```
///
/// **Truncated text**:
/// ```dart
/// ACUITooltip(
///   message: item.fullDescription,
///   child: Text(
///     item.fullDescription,
///     maxLines: 1,
///     overflow: TextOverflow.ellipsis,
///   ),
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **IconButton**: Tooltips on action icons
/// - **ACUIBadge**: Explain notification counts or statuses
/// - **ACUIAvatar**: Show user info on hover
/// - **Truncated Text**: Full text on hover
///
/// ## Platform notes
///
/// - **Desktop/Web**: Tooltips work perfectly with mouse hover
/// - **Mobile/Tablet**: No hover support - tooltips never show
/// - **Alternative for mobile**: Use LongPressGestureDetector or ACUIDialog
/// - Stack with Clip.none allows tooltip to overflow parent bounds
/// - No fade animation - appears/disappears instantly
///
/// See also: [ACUIDialog], [MouseRegion], [GestureDetector]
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
        widget.backgroundColor ?? theme.textColor.withValues(alpha: 0.9);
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
