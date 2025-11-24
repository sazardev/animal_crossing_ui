import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// Empty state displays for when your pockets are empty.
///
/// ## What it does
///
/// Shows centered message with optional icon, title, and action button when
/// there's no content to display. Uses friendly, encouraging messaging to guide
/// users toward actions. Vertically and horizontally centered with consistent spacing.
///
/// ## Contract
///
/// - **message**: Main explanatory text (required)
/// - **title**: Optional bold heading above message
/// - **icon**: Optional widget displayed above title (typically large icon/image)
/// - **action**: Optional callback when action button is pressed
/// - **actionLabel**: Button text (required if action provided)
///
/// Visual specs:
/// - Centered with mainAxisAlignment.center
/// - Icon size: 80x80px (constrained by SizedBox)
/// - Title: 24px bold
/// - Message: 16px with 70% opacity
/// - Action button: 24px horizontal, 12px vertical padding, 12px border radius
/// - Text alignment: center for all text
///
/// ## Quick start
///
/// ```dart
/// // Basic empty state
/// ACUIEmptyState(
///   message: 'No messages yet',
/// )
///
/// // With title and icon
/// ACUIEmptyState(
///   icon: Icon(Icons.inbox_outlined, size: 80),
///   title: 'No Items',
///   message: 'Your inventory is empty. Start collecting items!',
/// )
///
/// // With action button
/// ACUIEmptyState(
///   icon: Icon(Icons.people_outline, size: 80),
///   title: 'No Friends Yet',
///   message: 'Connect with other players to see them here.',
///   action: () => Navigator.pushNamed(context, '/add-friends'),
///   actionLabel: 'Add Friends',
/// )
///
/// // Custom icon widget
/// ACUIEmptyState(
///   icon: Image.asset('assets/empty_mailbox.png', width: 80, height: 80),
///   title: 'Mailbox Empty',
///   message: 'Check back later for new mail from villagers!',
/// )
/// ```
///
/// ## Developer tips
///
/// **Sizing**: EmptyState doesn't constrain its own size. Wrap in Expanded or
/// SizedBox to control dimensions:
/// ```dart
/// Expanded(
///   child: ACUIEmptyState(message: 'No items'),
/// )
/// ```
///
/// **List fallback**: Use with conditional rendering in lists:
/// ```dart
/// items.isEmpty
///   ? ACUIEmptyState(
///       message: 'No items to display',
///       action: loadItems,
///       actionLabel: 'Refresh',
///     )
///   : ListView.builder(...)
/// ```
///
/// **Icons**: icon prop accepts any widget but typically uses Icon or Image:
/// ```dart
/// // Icon
/// icon: Icon(Icons.search, size: 80, color: theme.textSecondaryColor)
///
/// // Image
/// icon: Image.asset('assets/empty.png', width: 80, height: 80)
///
/// // Custom widget
/// icon: ACUIAvatar(radius: 40, child: Text('?', style: TextStyle(fontSize: 48)))
/// ```
///
/// **Accessibility**: Ensure empty states are announced:
/// ```dart
/// Semantics(
///   label: '$title. $message',
///   child: ACUIEmptyState(...),
/// )
/// ```
///
/// ## Common patterns
///
/// **Empty list fallback**:
/// ```dart
/// Widget build(BuildContext context) {
///   if (items.isEmpty) {
///     return ACUIEmptyState(
///       icon: Icon(Icons.inventory_2_outlined, size: 80),
///       title: 'No Items',
///       message: 'Add your first item to get started.',
///       action: () => showAddItemDialog(),
///       actionLabel: 'Add Item',
///     );
///   }
///
///   return ListView.builder(
///     itemCount: items.length,
///     itemBuilder: (context, index) => ItemTile(items[index]),
///   );
/// }
/// ```
///
/// **Search results**:
/// ```dart
/// if (searchResults.isEmpty)
///   ACUIEmptyState(
///     icon: Icon(Icons.search_off, size: 80),
///     title: 'No Results',
///     message: 'Try searching with different keywords.',
///     action: () => searchController.clear(),
///     actionLabel: 'Clear Search',
///   )
/// ```
///
/// **Error state**:
/// ```dart
/// FutureBuilder<Data>(
///   future: fetchData(),
///   builder: (context, snapshot) {
///     if (snapshot.hasError) {
///       return ACUIEmptyState(
///         icon: Icon(Icons.error_outline, size: 80, color: theme.errorColor),
///         title: 'Something Went Wrong',
///         message: 'Unable to load data. Please try again.',
///         action: () => setState(() {}), // Rebuild to retry
///         actionLabel: 'Retry',
///       );
///     }
///
///     if (snapshot.hasData && snapshot.data!.isEmpty) {
///       return ACUIEmptyState(message: 'No data available');
///     }
///
///     return DataView(data: snapshot.data!);
///   },
/// )
/// ```
///
/// **First-time user experience**:
/// ```dart
/// if (!hasCompletedOnboarding)
///   ACUIEmptyState(
///     icon: Image.asset('assets/welcome.png', width: 120, height: 120),
///     title: 'Welcome to Island Life!',
///     message: 'Let\'s set up your profile and start your adventure.',
///     action: () => Navigator.pushNamed(context, '/onboarding'),
///     actionLabel: 'Get Started',
///   )
/// ```
///
/// **Conditional actions**:
/// ```dart
/// ACUIEmptyState(
///   icon: Icon(Icons.notifications_none, size: 80),
///   title: 'No Notifications',
///   message: hasNotificationsEnabled
///     ? 'You\'re all caught up!'
///     : 'Enable notifications to stay updated.',
///   action: !hasNotificationsEnabled
///     ? () => showEnableNotificationsDialog()
///     : null,
///   actionLabel: hasNotificationsEnabled ? null : 'Enable',
/// )
/// ```
///
/// **Collection completion**:
/// ```dart
/// if (collectedAll)
///   ACUIEmptyState(
///     icon: Icon(Icons.celebration, size: 80, color: theme.warningColor),
///     title: 'Collection Complete!',
///     message: 'You\'ve collected all ${totalItems} items. Amazing!',
///     action: () => shareAchievement(),
///     actionLabel: 'Share',
///   )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **Icon/Image**: Empty state illustrations
/// - **ListView**: Fallback when list is empty
/// - **FutureBuilder/StreamBuilder**: Loading/error states
/// - **Expanded**: Fill available space
///
/// ## Platform notes
///
/// - Center widget for horizontal and vertical centering
/// - Column with MainAxisSize.min (shrinks to content)
/// - All text uses TextAlign.center
/// - 32px padding on all sides
/// - Action button uses GestureDetector (no ripple)
/// - Works identically on all platforms
///
/// See also: [ACUILoadingSpinner], [ACUIBanner]
class ACUIEmptyState extends StatelessWidget {
  const ACUIEmptyState({
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.actionLabel,
    super.key,
  });

  final String message;
  final String? title;
  final Widget? icon;
  final VoidCallback? action;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            if (icon != null) ...[
              SizedBox(width: 80, height: 80, child: icon),
              const SizedBox(height: 24),
            ],

            // Title
            if (title != null) ...[
              Text(
                title!,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: theme.textColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
            ],

            // Message
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: theme.textColor.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),

            // Action button
            if (action != null && actionLabel != null) ...[
              const SizedBox(height: 24),
              GestureDetector(
                onTap: action,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    actionLabel!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
