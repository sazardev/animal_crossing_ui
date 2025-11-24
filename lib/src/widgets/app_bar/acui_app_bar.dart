import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// A navigation bar that sits at the top like the resident services building.
///
/// ACUIAppBar provides a horizontal bar for screen titles, navigation actions,
/// and leading widgets (like back buttons). Uses flat design with your theme's
/// primary color and automatic text contrast.
///
/// ## What it does
///
/// Creates a fixed-height horizontal bar with optional leading widget (left),
/// title (center-expanding), and action buttons (right). Automatically styles
/// text for contrast against the background color.
///
/// ## Contract
///
/// **Optional (all props are optional):**
/// - `leading`: Widget on the left (usually back button or menu icon)
/// - `title`: Center widget (usually Text with screen title)
/// - `actions`: List of widgets on the right (usually icon buttons)
/// - `backgroundColor`: Bar background color (default: theme primary color)
/// - `height`: Bar height in pixels (default: 56px)
/// - `padding`: Horizontal padding (default: 16px both sides)
///
/// **Layout:**
/// - Leading appears first with 8px right spacing
/// - Title expands to fill available space
/// - Actions appear last with 4px spacing between
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Simple title bar
/// ACUIAppBar(
///   title: Text('My Island'),
/// )
///
/// // With back button
/// ACUIAppBar(
///   leading: ACUIButton(
///     variant: ACUIButtonVariant.text,
///     onPressed: () => Navigator.pop(context),
///     child: Icon(Icons.arrow_back),
///   ),
///   title: Text('Settings'),
/// )
///
/// // With actions
/// ACUIAppBar(
///   title: Text('Villagers'),
///   actions: [
///     ACUIButton(
///       variant: ACUIButtonVariant.text,
///       onPressed: _search,
///       child: Icon(Icons.search),
///     ),
///     ACUIButton(
///       variant: ACUIButtonVariant.text,
///       onPressed: _showMenu,
///       child: Icon(Icons.more_vert),
///     ),
///   ],
/// )
/// ```
///
/// ## Key options
///
/// **Custom colors:**
/// ```dart
/// ACUIAppBar(
///   backgroundColor: ACUIColors.leafGreen,
///   title: Text('Special Event'),
/// )
/// ```
///
/// **Custom height:**
/// ```dart
/// ACUIAppBar(
///   height: 64, // Taller bar
///   title: Text('Large Title'),
/// )
/// ```
///
/// **Leading widgets:**
/// ```dart
/// // Back button
/// ACUIAppBar(
///   leading: GestureDetector(
///     onTap: () => Navigator.pop(context),
///     child: Icon(Icons.arrow_back, color: Colors.white),
///   ),
///   title: Text('Details'),
/// )
///
/// // Menu button (opens drawer)
/// ACUIAppBar(
///   leading: GestureDetector(
///     onTap: () => _scaffoldKey.currentState?.openDrawer(),
///     child: Icon(Icons.menu, color: Colors.white),
///   ),
///   title: Text('Home'),
/// )
/// ```
///
/// **Multiple actions:**
/// ```dart
/// ACUIAppBar(
///   title: Text('Photos'),
///   actions: [
///     IconButton(
///       icon: Icon(Icons.share, color: Colors.white),
///       onPressed: _share,
///     ),
///     IconButton(
///       icon: Icon(Icons.favorite, color: Colors.white),
///       onPressed: _favorite,
///     ),
///     IconButton(
///       icon: Icon(Icons.delete, color: Colors.white),
///       onPressed: _delete,
///     ),
///   ],
/// )
/// ```
///
/// ## Developer tips
///
/// **Text contrast:** Title text automatically uses surface color (white in
/// most themes) for contrast against the primary color background. If using
/// custom backgroundColor, ensure sufficient contrast:
/// ```dart
/// ACUIAppBar(
///   backgroundColor: Colors.white,
///   title: Text('Title', style: TextStyle(color: Colors.black)),
/// )
/// ```
///
/// **Safe area integration:** Place ACUIAppBar at the top of your screen,
/// wrapped in SafeArea to respect notches and status bars:
/// ```dart
/// Column(
///   children: [
///     SafeArea(
///       bottom: false,
///       child: ACUIAppBar(title: Text('Home')),
///     ),
///     Expanded(child: YourContent()),
///   ],
/// )
/// ```
///
/// **Responsive actions:** For mobile screens with limited space, consider
/// collapsing actions into a menu:
/// ```dart
/// ACUIAppBar(
///   title: Text('Settings'),
///   actions: [
///     if (MediaQuery.of(context).size.width > 600) ...[
///       // Show all actions on wide screens
///       IconButton(icon: Icon(Icons.edit), onPressed: _edit),
///       IconButton(icon: Icon(Icons.share), onPressed: _share),
///     ] else
///       // Show overflow menu on narrow screens
///       IconButton(icon: Icon(Icons.more_vert), onPressed: _showMenu),
///   ],
/// )
/// ```
///
/// **Performance:** AppBar is a simple container - no performance concerns.
/// Rebuilds only when parent rebuilds.
///
/// ## Common patterns
///
/// **Standard navigation:**
/// ```dart
/// ACUIAppBar(
///   leading: Navigator.canPop(context)
///       ? GestureDetector(
///           onTap: () => Navigator.pop(context),
///           child: Icon(Icons.arrow_back, color: Colors.white),
///         )
///       : null,
///   title: Text(widget.screenTitle),
/// )
/// ```
///
/// **Search bar:**
/// ```dart
/// ACUIAppBar(
///   title: _isSearching
///       ? ACUITextField(
///           placeholder: 'Search...',
///           onChanged: _search,
///         )
///       : Text('Items'),
///   actions: [
///     ACUIButton(
///       variant: ACUIButtonVariant.text,
///       onPressed: () => setState(() => _isSearching = !_isSearching),
///       child: Icon(_isSearching ? Icons.close : Icons.search),
///     ),
///   ],
/// )
/// ```
///
/// **With tabs (combine with ACUITabs):**
/// ```dart
/// Column(
///   children: [
///     ACUIAppBar(
///       title: Text('Collections'),
///     ),
///     ACUITabs(
///       tabs: ['Fish', 'Bugs', 'Fossils'],
///       onTabSelected: (index) => setState(() => _tab = index),
///     ),
///     Expanded(child: _buildTabContent()),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUIButton`: For leading and action buttons
/// - `ACUITextField`: For search bars in title area
/// - `ACUIDrawer`: As top bar in drawer + app bar layouts
/// - `ACUIScaffold`: As the appBar property in scaffolds
///
/// ## Platform notes
///
/// - **All platforms:** Consistent flat design
/// - **Mobile:** Consider 56-64px height for touch targets
/// - **Desktop/Web:** May use larger height (64-72px) for prominence
/// - **Safe area:** Always wrap in SafeArea on mobile to avoid notches
///
/// See also: ACUIScaffold for complete screen layouts, ACUIDrawer for side navigation
class ACUIAppBar extends StatelessWidget {
  const ACUIAppBar({
    this.leading,
    this.title,
    this.actions = const [],
    this.backgroundColor,
    this.height = 56.0,
    this.padding = const EdgeInsets.symmetric(horizontal: ACUISpacing.md),
    super.key,
  });

  final Widget? leading;
  final Widget? title;
  final List<Widget> actions;
  final Color? backgroundColor;
  final double height;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.primaryColor;
    // Use surface color for text/icons on primary background for proper contrast
    final contrastColor = theme.surfaceColor;

    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(color: effectiveBackgroundColor),
      child: DefaultTextStyle(
        style: ACUITextStyles.bodyMedium.copyWith(color: contrastColor),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: ACUISpacing.sm),
            ],
            if (title != null)
              Expanded(
                child: DefaultTextStyle(
                  style: ACUITextStyles.headlineSmall.copyWith(
                    color: contrastColor,
                  ),
                  child: title!,
                ),
              ),
            if (actions.isNotEmpty) ...[
              const SizedBox(width: ACUISpacing.sm),
              ...actions.map(
                (action) => Padding(
                  padding: const EdgeInsets.only(left: ACUISpacing.xs),
                  child: action,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
