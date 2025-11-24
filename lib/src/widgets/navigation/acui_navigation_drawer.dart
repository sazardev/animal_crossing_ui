import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// Side navigation drawer panel, alternative to ACUIDrawer with different structure.
///
/// ## What it does
///
/// Vertical navigation panel with optional header/footer. Scrollable list of items.
/// ACUINavigationDrawerItem for menu entries with selection state. Typically used
/// in Scaffold drawer or as permanent side panel. Fixed width (defaults to 280px).
///
/// ## Contract
///
/// **ACUINavigationDrawer**:
/// - **children**: List of widgets (typically ACUINavigationDrawerItem, required)
/// - **header**: Optional widget at top (logo, user profile)
/// - **footer**: Optional widget at bottom (logout, settings)
/// - **backgroundColor**: Panel background (defaults to theme surfaceColor)
/// - **width**: Panel width in pixels (defaults to 280)
///
/// **ACUINavigationDrawerItem**:
/// - **label**: Item text (required)
/// - **onTap**: Tap callback (required)
/// - **icon**: Optional leading icon
/// - **selected**: Selection state (defaults to false)
///
/// Visual specs:
/// - Default width: 280px
/// - Items: Rounded (8px), primary color at 20% opacity when selected
/// - Footer: Separated by 2px border line
/// - Scrollable content area
///
/// ## Quick start
///
/// ```dart
/// ACUINavigationDrawer(
///   children: [
///     ACUINavigationDrawerItem(
///       label: 'Home',
///       icon: Icon(Icons.home),
///       selected: currentPage == 'home',
///       onTap: () => navigateTo('home'),
///     ),
///     ACUINavigationDrawerItem(
///       label: 'Profile',
///       icon: Icon(Icons.person),
///       selected: currentPage == 'profile',
///       onTap: () => navigateTo('profile'),
///     ),
///   ],
/// )
///
/// // With header and footer
/// ACUINavigationDrawer(
///   header: Padding(
///     padding: EdgeInsets.all(ACUISpacing.lg),
///     child: Column(
///       children: [
///         ACUIAvatar(radius: 40),
///         SizedBox(height: ACUISpacing.sm),
///         Text('Username', style: ACUITextStyles.titleMedium),
///       ],
///     ),
///   ),
///   children: navigationItems,
///   footer: Padding(
///     padding: EdgeInsets.all(ACUISpacing.md),
///     child: ACUIButton(
///       onPressed: logout,
///       child: Text('Log Out'),
///     ),
///   ),
/// )
/// ```
///
/// ## Developer tips
///
/// **Selection state**: Track current page and mark selected item:
/// ```dart
/// String currentPage = 'home';
///
/// ACUINavigationDrawerItem(
///   label: 'Home',
///   selected: currentPage == 'home',
///   onTap: () => setState(() => currentPage = 'home'),
/// )
/// ```
///
/// **In Scaffold drawer**:
/// ```dart
/// Scaffold(
///   drawer: ACUINavigationDrawer(children: items),
///   body: content,
/// )
/// ```
///
/// **Permanent side panel**:
/// ```dart
/// Row(
///   children: [
///     ACUINavigationDrawer(children: items),
///     Expanded(child: mainContent),
///   ],
/// )
/// ```
///
/// ## Platform notes
///
/// - Fixed width panel (280px default)
/// - Scrollable content
/// - Optional header/footer
/// - No Material/Cupertino dependencies
///
/// See also: [ACUIDrawer], [Drawer], [ACUIBottomNavigationBar]
class ACUINavigationDrawer extends StatelessWidget {
  const ACUINavigationDrawer({
    required this.children,
    this.header,
    this.footer,
    this.backgroundColor,
    this.width = 280,
    super.key,
  });

  final List<Widget> children;
  final Widget? header;
  final Widget? footer;
  final Color? backgroundColor;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.surfaceColor;

    return Container(
      width: width,
      decoration: BoxDecoration(color: effectiveBackgroundColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) header!,
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(ACUISpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
          if (footer != null) ...[
            Container(height: 2, color: theme.borderColor),
            footer!,
          ],
        ],
      ),
    );
  }
}

/// A navigation drawer item widget.
class ACUINavigationDrawerItem extends StatelessWidget {
  const ACUINavigationDrawerItem({
    required this.label,
    required this.onTap,
    this.icon,
    this.selected = false,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final Widget? icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(ACUISpacing.md),
        margin: const EdgeInsets.only(bottom: ACUISpacing.xs),
        decoration: BoxDecoration(
          color: selected
              ? theme.primaryColor.withValues(alpha: 0.2)
              : const Color(0x00000000),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: ACUISpacing.sm)],
            Expanded(
              child: Text(
                label,
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: selected ? theme.primaryColor : theme.textColor,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
