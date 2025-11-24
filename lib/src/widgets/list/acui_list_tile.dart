import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// List item layout, organized like Tom Nook's inventory catalog.
///
/// ## What it does
///
/// Provides standard list item structure with leading widget, title, subtitle, and
/// trailing widget. Handles tap interactions and applies consistent spacing and
/// styling. Essentially a Row with smart layout conventions.
///
/// ## Contract
///
/// - **leading**: Optional widget at the start (typically Icon or Avatar)
/// - **title**: Optional main content widget (typically Text)
/// - **subtitle**: Optional secondary text below title
/// - **trailing**: Optional widget at the end (typically Icon or Text)
/// - **onTap**: Optional tap callback (adds GestureDetector when provided)
/// - **padding**: Inner padding (defaults to ACUISpacing.md on all sides)
/// - **backgroundColor**: Optional background color for the tile
///
/// Layout structure:
/// - Row: [leading] [spacing] [Column: title, subtitle] [spacing] [trailing]
/// - Leading/trailing spacing: ACUISpacing.md (16px)
/// - Title-subtitle spacing: ACUISpacing.xxs (4px)
/// - Title uses bodyLarge text style
/// - Subtitle uses bodySmall with secondary text color
///
/// ## Quick start
///
/// ```dart
/// // Basic text-only tile
/// ACUIListTile(
///   title: Text('Settings'),
///   onTap: () => Navigator.push(...),
/// )
///
/// // With icon and subtitle
/// ACUIListTile(
///   leading: Icon(Icons.person),
///   title: Text('John Doe'),
///   subtitle: Text('john@example.com'),
///   onTap: () {},
/// )
///
/// // With trailing chevron
/// ACUIListTile(
///   leading: ACUIAvatar(radius: 20, image: NetworkImage(user.avatarUrl)),
///   title: Text(user.name),
///   subtitle: Text(user.status),
///   trailing: Icon(Icons.chevron_right),
///   onTap: () => viewProfile(user),
/// )
///
/// // With background color
/// ACUIListTile(
///   backgroundColor: theme.primaryColor.withValues(alpha: 0.1),
///   leading: Icon(Icons.star, color: theme.primaryColor),
///   title: Text('Featured Item'),
///   subtitle: Text('Limited time offer'),
/// )
///
/// // Custom padding
/// ACUIListTile(
///   padding: EdgeInsets.symmetric(
///     horizontal: ACUISpacing.lg,
///     vertical: ACUISpacing.sm,
///   ),
///   title: Text('Compact tile'),
/// )
/// ```
///
/// ## Developer tips
///
/// **Accessibility**: GestureDetector with HitTestBehavior.opaque makes entire
/// tile tappable. Add semantic labels for screen readers:
/// ```dart
/// Semantics(
///   button: true,
///   label: 'Open ${item.name} details',
///   child: ACUIListTile(
///     title: Text(item.name),
///     onTap: () {},
///   ),
/// )
/// ```
///
/// **Separators**: Use ACUIDivider between tiles or ListView.separated:
/// ```dart
/// ListView.separated(
///   itemCount: items.length,
///   separatorBuilder: (context, index) => ACUIDivider(),
///   itemBuilder: (context, index) => ACUIListTile(...),
/// )
/// ```
///
/// **Interactive state**: Tile doesn't show press effects. For visual feedback,
/// wrap in a custom GestureDetector with color changes or use AnimatedContainer:
/// ```dart
/// AnimatedContainer(
///   duration: Duration(milliseconds: 150),
///   color: isPressed ? theme.primaryColor.withValues(alpha: 0.1) : null,
///   child: ACUIListTile(...),
/// )
/// ```
///
/// **Performance**: Tiles are lightweight - just a Row with optional GestureDetector.
/// Safe to use in long lists with ListView.builder.
///
/// **Null safety**: All widgets are optional. Tile handles null gracefully with
/// conditional rendering.
///
/// ## Common patterns
///
/// **Settings screen**:
/// ```dart
/// ListView(
///   children: [
///     ACUISection(title: 'Account'),
///     ACUIListTile(
///       leading: Icon(Icons.person),
///       title: Text('Profile'),
///       trailing: Icon(Icons.chevron_right),
///       onTap: () => Navigator.pushNamed(context, '/profile'),
///     ),
///     ACUIListTile(
///       leading: Icon(Icons.security),
///       title: Text('Privacy'),
///       trailing: Icon(Icons.chevron_right),
///       onTap: () => Navigator.pushNamed(context, '/privacy'),
///     ),
///     ACUIDivider(),
///     ACUISection(title: 'Preferences'),
///     ACUIListTile(
///       leading: Icon(Icons.notifications),
///       title: Text('Notifications'),
///       trailing: ACUISwitch(
///         value: notificationsEnabled,
///         onChanged: (value) => setState(() => notificationsEnabled = value),
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Chat list**:
/// ```dart
/// ListView.builder(
///   itemCount: chats.length,
///   itemBuilder: (context, index) {
///     final chat = chats[index];
///     return ACUIListTile(
///       leading: ACUIBadge(
///         showBadge: chat.unreadCount > 0,
///         label: '${chat.unreadCount}',
///         child: ACUIAvatar(
///           radius: 24,
///           image: NetworkImage(chat.avatarUrl),
///         ),
///       ),
///       title: Text(chat.name),
///       subtitle: Text(
///         chat.lastMessage,
///         maxLines: 1,
///         overflow: TextOverflow.ellipsis,
///       ),
///       trailing: Text(
///         formatTime(chat.timestamp),
///         style: ACUITextStyles.labelSmall,
///       ),
///       onTap: () => openChat(chat.id),
///     );
///   },
/// )
/// ```
///
/// **Selectable list**:
/// ```dart
/// ListView.builder(
///   itemCount: options.length,
///   itemBuilder: (context, index) {
///     final option = options[index];
///     final isSelected = selectedId == option.id;
///
///     return ACUIListTile(
///       backgroundColor: isSelected
///         ? theme.primaryColor.withValues(alpha: 0.1)
///         : null,
///       leading: Icon(
///         option.icon,
///         color: isSelected ? theme.primaryColor : null,
///       ),
///       title: Text(option.title),
///       trailing: isSelected
///         ? Icon(Icons.check, color: theme.primaryColor)
///         : null,
///       onTap: () => setState(() => selectedId = option.id),
///     );
///   },
/// )
/// ```
///
/// **Search results**:
/// ```dart
/// ListView.builder(
///   itemCount: results.length,
///   itemBuilder: (context, index) {
///     final result = results[index];
///     return ACUIListTile(
///       leading: ACUIAvatar(
///         radius: 18,
///         child: Icon(result.icon, size: 20),
///       ),
///       title: RichText(
///         text: TextSpan(
///           children: highlightQuery(result.title, query),
///           style: ACUITextStyles.bodyLarge,
///         ),
///       ),
///       subtitle: Text(result.category),
///       onTap: () => openResult(result),
///     );
///   },
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIAvatar**: Leading widget for user lists
/// - **ACUIBadge**: Notification indicators on avatars or icons
/// - **ACUISwitch/ACUICheckbox**: Trailing widget for toggles
/// - **ACUISection**: Group related tiles with headers
/// - **ACUIDivider**: Separate tile groups
/// - **ListView.separated/ListView.builder**: List containers
///
/// ## Platform notes
///
/// - Pure Row-based layout - no Material ListTile dependencies
/// - GestureDetector with HitTestBehavior.opaque for full-width taps
/// - No ripple effects (add custom if needed)
/// - Column with MainAxisSize.min prevents unnecessary expansion
/// - Works identically on all platforms
///
/// See also: [ACUIAvatar], [ACUIBadge], [ACUISection], [ACUIDivider]
class ACUIListTile extends StatelessWidget {
  const ACUIListTile({
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.padding = const EdgeInsets.all(ACUISpacing.md),
    this.backgroundColor,
    super.key,
  });

  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    Widget content = Padding(
      padding: padding,
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: ACUISpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  DefaultTextStyle(
                    style: ACUITextStyles.bodyLarge.copyWith(
                      color: theme.textColor,
                    ),
                    child: title!,
                  ),
                if (subtitle != null) ...[
                  const SizedBox(height: ACUISpacing.xxs),
                  DefaultTextStyle(
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textSecondaryColor,
                    ),
                    child: subtitle!,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: ACUISpacing.md),
            trailing!,
          ],
        ],
      ),
    );

    if (backgroundColor != null) {
      content = ColoredBox(color: backgroundColor!, child: content);
    }

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: content,
      );
    }

    return content;
  }
}
