import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// Notification badges for your UI, like unread Nook Miles rewards.
///
/// ## What it does
///
/// Displays a small badge (dot or label) overlaid on another widget. Perfect for
/// showing notification counts, status indicators, or unread item counts. The badge
/// positions itself in the top-right corner by default but can be adjusted with offset.
///
/// ## Contract
///
/// - **child**: The widget to overlay the badge on (required)
/// - **label**: Optional text to display in badge. If null, shows a simple dot
/// - **badgeColor**: Badge background color (defaults to theme error color)
/// - **textColor**: Badge text color (defaults to theme surface color)
/// - **offset**: Position adjustment from top-right corner (defaults to 0,0)
/// - **showBadge**: Whether to show the badge (defaults to true)
///
/// Badge sizing:
/// - Dot badge: 16x16px circular
/// - Label badge: Auto-sized with 6px horizontal, 2px vertical padding
/// - Text style: labelSmall from theme
///
/// ## Quick start
///
/// ```dart
/// // Simple notification dot
/// ACUIBadge(
///   child: ACUIIcon(Icons.mail_outline, size: 24),
/// )
///
/// // Notification count
/// ACUIBadge(
///   label: '5',
///   child: ACUIIcon(Icons.notifications_outlined, size: 24),
/// )
///
/// // Conditional badge (new messages indicator)
/// ACUIBadge(
///   showBadge: unreadCount > 0,
///   label: '$unreadCount',
///   child: ACUIIcon(Icons.chat_bubble_outline, size: 24),
/// )
///
/// // Custom positioned badge
/// ACUIBadge(
///   label: 'NEW',
///   offset: Offset(-8, -8), // Move further top-right
///   badgeColor: ACUITheme.of(context).successColor,
///   child: ACUIButton(
///     label: 'Feature',
///     onPressed: () {},
///   ),
/// )
///
/// // Shopping cart with item count
/// ACUIBadge(
///   label: cartItems.length > 99 ? '99+' : '${cartItems.length}',
///   child: ACUIIcon(Icons.shopping_cart_outlined, size: 28),
/// )
/// ```
///
/// ## Developer tips
///
/// **Accessibility**: Badge is purely visual. Ensure parent widget has proper
/// semantic labels:
/// ```dart
/// Semantics(
///   label: 'Messages, $unreadCount unread',
///   child: ACUIBadge(
///     label: '$unreadCount',
///     child: ACUIIcon(Icons.mail, size: 24),
///   ),
/// )
/// ```
///
/// **Performance**: Badge uses Stack with Clip.none for overflow. This is
/// efficient but watch for excessive nesting.
///
/// **Large numbers**: Cap labels at reasonable lengths (e.g., "99+") to prevent
/// layout overflow:
/// ```dart
/// final displayCount = count > 99 ? '99+' : '$count';
/// ACUIBadge(label: displayCount, child: icon)
/// ```
///
/// **Animation**: Badge does not animate. For animated appearance, wrap in
/// AnimatedOpacity or AnimatedScale:
/// ```dart
/// AnimatedScale(
///   scale: showNotification ? 1.0 : 0.0,
///   duration: Duration(milliseconds: 200),
///   child: ACUIBadge(label: '1', child: icon),
/// )
/// ```
///
/// ## Common patterns
///
/// **Bottom navigation with badges**:
/// ```dart
/// ACUIBottomNavigationBar(
///   items: [
///     ACUIBottomNavigationBarItem(
///       icon: ACUIBadge(
///         label: '$messageCount',
///         showBadge: messageCount > 0,
///         child: Icon(Icons.chat),
///       ),
///       label: 'Messages',
///     ),
///     // ... other items
///   ],
/// )
/// ```
///
/// **AppBar action with notification**:
/// ```dart
/// ACUIAppBar(
///   actions: [
///     ACUIBadge(
///       showBadge: hasNewAlerts,
///       child: IconButton(
///         icon: Icon(Icons.notifications),
///         onPressed: () => Navigator.push(...),
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Profile picture with online status**:
/// ```dart
/// ACUIBadge(
///   badgeColor: user.isOnline ? Colors.green : Colors.grey,
///   offset: Offset(-2, -2),
///   child: ACUIAvatar(
///     radius: 20,
///     image: NetworkImage(user.avatarUrl),
///   ),
/// )
/// ```
///
/// **Settings with "New" indicator**:
/// ```dart
/// ACUIListTile(
///   leading: ACUIBadge(
///     label: 'NEW',
///     badgeColor: theme.primaryColor,
///     child: Icon(Icons.settings),
///   ),
///   title: Text('New Feature Settings'),
///   onTap: () {},
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIIcon**: Most common use case for icon badges
/// - **ACUIAvatar**: Status indicators on profile pictures
/// - **ACUIButton**: "New" or notification indicators on buttons
/// - **ACUIBottomNavigationBarItem**: Notification badges on nav items
///
/// ## Platform notes
///
/// - Badge uses Stack with Clip.none - renders correctly on all platforms
/// - No Material or Cupertino dependencies - pure positioning logic
/// - Dot badge uses BoxShape.circle for perfect circles everywhere
/// - Label badge uses BorderRadius.circular(8) for rounded rectangle
///
/// See also: [ACUIIcon], [ACUIAvatar], [ACUIBottomNavigationBar]
class ACUIBadge extends StatelessWidget {
  const ACUIBadge({
    required this.child,
    this.label,
    this.badgeColor,
    this.textColor,
    this.offset = const Offset(0, 0),
    this.showBadge = true,
    super.key,
  });

  final Widget child;
  final String? label;
  final Color? badgeColor;
  final Color? textColor;
  final Offset offset;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBadgeColor = badgeColor ?? theme.errorColor;
    final effectiveTextColor = textColor ?? theme.surfaceColor;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (showBadge)
          Positioned(
            right: offset.dx,
            top: offset.dy,
            child: Container(
              padding: label != null
                  ? const EdgeInsets.symmetric(horizontal: 6, vertical: 2)
                  : null,
              constraints: label != null
                  ? null
                  : const BoxConstraints(minWidth: 16, minHeight: 16),
              decoration: BoxDecoration(
                color: effectiveBadgeColor,
                shape: label != null ? BoxShape.rectangle : BoxShape.circle,
                borderRadius: label != null ? BorderRadius.circular(8) : null,
              ),
              child: label != null
                  ? Center(
                      child: Text(
                        label!,
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: effectiveTextColor,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
      ],
    );
  }
}
