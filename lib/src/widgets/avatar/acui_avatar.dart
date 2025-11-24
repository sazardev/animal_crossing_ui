import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// User avatars that look fresh out of the Nook Phone passport editor.
///
/// ## What it does
///
/// Displays circular profile pictures or placeholder content (text, icons). Handles
/// both network/asset images and fallback content gracefully. The avatar automatically
/// centers its child and applies appropriate text styling.
///
/// ## Contract
///
/// - **radius**: Avatar radius in logical pixels (defaults to 20.0, diameter = 40px)
/// - **image**: Optional ImageProvider for profile picture
/// - **child**: Optional widget for placeholder (typically Text or Icon)
/// - **backgroundColor**: Background color when no image (defaults to theme primary)
/// - **foregroundColor**: Text/icon color when no image (defaults to theme surface)
///
/// Rendering priority:
/// 1. If image provided: Shows image with BoxFit.cover
/// 2. If child provided (no image): Shows child with background color
/// 3. If neither: Empty circular container with background color
///
/// Text styling: child wrapped in DefaultTextStyle with titleMedium
///
/// ## Quick start
///
/// ```dart
/// // Image avatar
/// ACUIAvatar(
///   radius: 24,
///   image: NetworkImage('https://example.com/avatar.jpg'),
/// )
///
/// // Text initials
/// ACUIAvatar(
///   radius: 20,
///   child: Text('AB'),
/// )
///
/// // Icon placeholder
/// ACUIAvatar(
///   radius: 18,
///   backgroundColor: theme.primaryColor.withValues(alpha: 0.2),
///   foregroundColor: theme.primaryColor,
///   child: Icon(Icons.person, size: 24),
/// )
///
/// // Large profile avatar
/// ACUIAvatar(
///   radius: 48,
///   image: AssetImage('assets/profile.png'),
/// )
///
/// // Color-coded avatar (teams, categories)
/// ACUIAvatar(
///   radius: 16,
///   backgroundColor: Colors.blue,
///   child: Text('M', style: TextStyle(fontSize: 12)),
/// )
/// ```
///
/// ## Developer tips
///
/// **Image loading**: Use ImageProvider subclasses for flexibility:
/// ```dart
/// // Network with caching
/// ACUIAvatar(image: NetworkImage(url))
///
/// // Asset
/// ACUIAvatar(image: AssetImage('assets/avatar.png'))
///
/// // Memory (from bytes)
/// ACUIAvatar(image: MemoryImage(uint8list))
/// ```
///
/// **Initials extraction**: Extract user initials programmatically:
/// ```dart
/// String getInitials(String name) {
///   final parts = name.trim().split(' ');
///   if (parts.length >= 2) {
///     return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
///   }
///   return name.isNotEmpty ? name[0].toUpperCase() : '';
/// }
///
/// ACUIAvatar(
///   child: Text(getInitials(user.name)),
/// )
/// ```
///
/// **Accessibility**: Add semantic labels for screen readers:
/// ```dart
/// Semantics(
///   label: '${user.name} profile picture',
///   child: ACUIAvatar(image: NetworkImage(user.avatarUrl)),
/// )
/// ```
///
/// **Performance**: NetworkImage caches automatically. For lists with many avatars,
/// consider limiting total loaded images or using lower resolution thumbnails.
///
/// **Responsive sizing**: Scale avatar size based on screen:
/// ```dart
/// final avatarSize = ACUIResponsive.of(context).value(
///   mobile: 20.0,
///   tablet: 24.0,
///   desktop: 28.0,
/// );
/// ACUIAvatar(radius: avatarSize, ...)
/// ```
///
/// ## Common patterns
///
/// **User list with avatars**:
/// ```dart
/// ListView.builder(
///   itemCount: users.length,
///   itemBuilder: (context, index) {
///     final user = users[index];
///     return ACUIListTile(
///       leading: ACUIAvatar(
///         radius: 20,
///         image: user.avatarUrl != null
///           ? NetworkImage(user.avatarUrl!)
///           : null,
///         child: user.avatarUrl == null
///           ? Text(getInitials(user.name))
///           : null,
///       ),
///       title: Text(user.name),
///       subtitle: Text(user.email),
///     );
///   },
/// )
/// ```
///
/// **Avatar with status badge**:
/// ```dart
/// ACUIBadge(
///   badgeColor: user.isOnline ? Colors.green : Colors.grey,
///   offset: Offset(-4, -4),
///   child: ACUIAvatar(
///     radius: 24,
///     image: NetworkImage(user.avatarUrl),
///   ),
/// )
/// ```
///
/// **Avatar grid (team members)**:
/// ```dart
/// Wrap(
///   spacing: 8,
///   runSpacing: 8,
///   children: team.members.map((member) {
///     return Column(
///       mainAxisSize: MainAxisSize.min,
///       children: [
///         ACUIAvatar(
///           radius: 28,
///           image: NetworkImage(member.avatarUrl),
///         ),
///         SizedBox(height: 4),
///         Text(member.name, style: ACUITextStyles.labelSmall),
///       ],
///     );
///   }).toList(),
/// )
/// ```
///
/// **Color-coded category avatars**:
/// ```dart
/// final categoryColors = {
///   'Design': Colors.purple,
///   'Code': Colors.blue,
///   'QA': Colors.green,
/// };
///
/// ACUIAvatar(
///   radius: 18,
///   backgroundColor: categoryColors[category]!,
///   child: Text(
///     category[0],
///     style: TextStyle(fontWeight: FontWeight.bold),
///   ),
/// )
/// ```
///
/// **Drawer header with profile**:
/// ```dart
/// ACUIDrawer(
///   header: ACUIDrawerHeader(
///     child: Column(
///       mainAxisAlignment: MainAxisAlignment.center,
///       children: [
///         ACUIAvatar(
///           radius: 36,
///           image: NetworkImage(currentUser.avatarUrl),
///         ),
///         SizedBox(height: 12),
///         Text(currentUser.name, style: ACUITextStyles.titleLarge),
///         Text(currentUser.email, style: ACUITextStyles.bodySmall),
///       ],
///     ),
///   ),
///   // ... drawer items
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIBadge**: Status indicators (online, away, notifications)
/// - **ACUIListTile**: Leading widget for user lists
/// - **ACUICard**: Profile cards with avatar headers
/// - **ACUIDrawerHeader**: User profile in navigation drawer
///
/// ## Platform notes
///
/// - Uses BoxShape.circle for perfect circles on all platforms
/// - BoxFit.cover ensures images fill avatar without distortion
/// - No Material or Cupertino dependencies - pure Container + decoration
/// - Image loading errors handled by Flutter's ImageProvider internally
/// - Supports all ImageProvider types (Network, Asset, Memory, File)
///
/// See also: [ACUIBadge], [ACUIListTile], [ACUIDrawerHeader]
class ACUIAvatar extends StatelessWidget {
  const ACUIAvatar({
    this.child,
    this.backgroundColor,
    this.foregroundColor,
    this.radius = 20.0,
    this.image,
    super.key,
  });

  final Widget? child;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double radius;
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.primaryColor;
    final effectiveForegroundColor = foregroundColor ?? theme.surfaceColor;

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: image == null ? effectiveBackgroundColor : null,
        shape: BoxShape.circle,
        image: image != null
            ? DecorationImage(image: image!, fit: BoxFit.cover)
            : null,
      ),
      child: image == null && child != null
          ? Center(
              child: DefaultTextStyle(
                style: ACUITextStyles.titleMedium.copyWith(
                  color: effectiveForegroundColor,
                ),
                child: child!,
              ),
            )
          : null,
    );
  }
}
