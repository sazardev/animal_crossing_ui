import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_theme_data.dart';

/// Banner type variations for different message contexts.
enum ACUIBannerType { info, warning, success, error }

/// Notification banners like Isabelle's morning announcements.
///
/// ## What it does
///
/// Displays colored notification banners with optional title, leading icon, and
/// dismiss action. Color scheme changes based on type (info, warning, success, error).
/// Uses flat design with 15% opacity background and rounded corners.
///
/// ## Contract
///
/// - **message**: Main banner text (required)
/// - **type**: Banner variant from ACUIBannerType enum (defaults to info)
/// - **title**: Optional bold heading above message
/// - **leading**: Optional widget at start (typically icon)
/// - **trailing**: Optional widget at end (typically close button)
/// - **onDismiss**: Optional callback when dismiss is triggered
///
/// Color mapping:
/// - info: theme primary color
/// - warning: #FFCC66 (warm yellow)
/// - success: #88DD88 (fresh green)
/// - error: #FF8888 (soft red)
///
/// Background: color at 15% opacity with 12px border radius
///
/// ## Quick start
///
/// ```dart
/// // Info banner
/// ACUIBanner(
///   message: 'Your island has new visitors!',
/// )
///
/// // Warning with title
/// ACUIBanner(
///   type: ACUIBannerType.warning,
///   title: 'Low on Bells',
///   message: 'Consider selling some items to Tom Nook.',
/// )
///
/// // Success banner
/// ACUIBanner(
///   type: ACUIBannerType.success,
///   message: 'Profile updated successfully!',
///   leading: Icon(Icons.check_circle, size: 24),
/// )
///
/// // Dismissible error
/// ACUIBanner(
///   type: ACUIBannerType.error,
///   title: 'Connection Failed',
///   message: 'Please check your internet connection.',
///   onDismiss: () => setState(() => showBanner = false),
/// )
/// ```
///
/// ## Developer tips
///
/// **Dismissal**: onDismiss doesn't auto-hide banner. Handle state externally:
/// ```dart
/// if (showBanner)
///   ACUIBanner(
///     message: 'Welcome!',
///     onDismiss: () => setState(() => showBanner = false),
///   )
/// ```
///
/// **Icons**: Use leading for contextual icons:
/// ```dart
/// ACUIBanner(
///   type: ACUIBannerType.warning,
///   leading: Icon(Icons.warning, size: 24, color: Colors.orange),
///   message: 'Your session will expire soon',
/// )
/// ```
///
/// **Auto-dismiss**: Combine with Timer for temporary banners:
/// ```dart
/// void showTemporaryBanner() {
///   setState(() => showBanner = true);
///   Timer(Duration(seconds: 3), () {
///     setState(() => showBanner = false);
///   });
/// }
/// ```
///
/// **Accessibility**: Banners should announce important information:
/// ```dart
/// Semantics(
///   liveRegion: true,
///   child: ACUIBanner(message: 'Item added to cart'),
/// )
/// ```
///
/// ## Common patterns
///
/// **Top-of-screen notification**:
/// ```dart
/// Column(
///   children: [
///     if (hasNotification)
///       ACUIBanner(
///         type: ACUIBannerType.info,
///         message: notification.message,
///         trailing: IconButton(
///           icon: Icon(Icons.close, size: 20),
///           onPressed: () => dismissNotification(),
///         ),
///       ),
///     Expanded(child: MainContent()),
///   ],
/// )
/// ```
///
/// **Form validation messages**:
/// ```dart
/// Column(
///   children: [
///     if (errorMessage != null)
///       Padding(
///         padding: EdgeInsets.only(bottom: ACUISpacing.md),
///         child: ACUIBanner(
///           type: ACUIBannerType.error,
///           message: errorMessage!,
///           onDismiss: () => setState(() => errorMessage = null),
///         ),
///       ),
///     ACUITextField(...),
///     ACUIButton(...),
///   ],
/// )
/// ```
///
/// **Multi-type notification system**:
/// ```dart
/// class NotificationManager extends StatefulWidget {
///   @override
///   _NotificationManagerState createState() => _NotificationManagerState();
/// }
///
/// class _NotificationManagerState extends State<NotificationManager> {
///   final List<NotificationItem> _notifications = [];
///
///   void showNotification(String message, ACUIBannerType type) {
///     setState(() {
///       _notifications.add(NotificationItem(message, type));
///     });
///     Timer(Duration(seconds: 5), () {
///       setState(() => _notifications.removeAt(0));
///     });
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: _notifications.map((notif) {
///         return Padding(
///           padding: EdgeInsets.only(bottom: ACUISpacing.sm),
///           child: ACUIBanner(
///             type: notif.type,
///             message: notif.message,
///             onDismiss: () {
///               setState(() => _notifications.remove(notif));
///             },
///           ),
///         );
///       }).toList(),
///     );
///   }
/// }
/// ```
///
/// **Feature announcements**:
/// ```dart
/// ACUIBanner(
///   type: ACUIBannerType.info,
///   title: 'New Feature Available!',
///   message: 'Try our new island designer tool.',
///   leading: Icon(Icons.auto_awesome, size: 24),
///   trailing: ACUIButton(
///     label: 'Try Now',
///     variant: ACUIButtonVariant.text,
///     size: ACUIButtonSize.small,
///     onPressed: () => Navigator.pushNamed(context, '/designer'),
///   ),
/// )
/// ```
///
/// **System status**:
/// ```dart
/// if (isOffline)
///   ACUIBanner(
///     type: ACUIBannerType.warning,
///     message: 'You are currently offline. Some features may be unavailable.',
///     leading: Icon(Icons.wifi_off, size: 24),
///   )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **Icons**: Leading/trailing indicators
/// - **ACUIButton**: Action buttons in trailing
/// - **Column**: Stack multiple banners
/// - **Scaffold**: Top-level notifications
///
/// ## Platform notes
///
/// - Container with colored background (15% opacity)
/// - Row-based layout with Expanded for message
/// - 12px border radius for rounded corners
/// - No animations (add AnimatedOpacity externally)
/// - Works identically on all platforms
///
/// See also: [ACUIDialog], [ACUIToast]
class ACUIBanner extends StatelessWidget {
  const ACUIBanner({
    required this.message,
    this.type = ACUIBannerType.info,
    this.title,
    this.leading,
    this.trailing,
    this.onDismiss,
    super.key,
  });

  final String message;
  final ACUIBannerType type;
  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onDismiss;

  Color _getColorForType(ACUIThemeData themeData) {
    switch (type) {
      case ACUIBannerType.info:
        return themeData.primaryColor;
      case ACUIBannerType.warning:
        return const Color(0xFFFFCC66); // Warm yellow
      case ACUIBannerType.success:
        return const Color(0xFF88DD88); // Fresh green
      case ACUIBannerType.error:
        return const Color(0xFFFF8888); // Soft red
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeData = ACUITheme.of(context);
    final bannerColor = _getColorForType(themeData);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bannerColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Leading icon
          if (leading != null) ...[
            SizedBox(width: 24, height: 24, child: leading),
            const SizedBox(width: 12),
          ],

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                if (title != null) ...[
                  Text(
                    title!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: themeData.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],

                // Message
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 14,
                    color: themeData.textColor.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),

          // Trailing or dismiss button
          if (trailing != null) ...[
            const SizedBox(width: 12),
            SizedBox(width: 24, height: 24, child: trailing),
          ] else if (onDismiss != null) ...[
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onDismiss,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: themeData.textColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '×',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: themeData.textColor.withValues(alpha: 0.6),
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
