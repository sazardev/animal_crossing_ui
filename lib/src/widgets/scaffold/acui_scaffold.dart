import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_responsive.dart';
import '../app_bar/acui_app_bar.dart';
import '../cards/acui_card.dart';
import '../drawer/acui_drawer.dart';
import '../navigation/acui_bottom_navigation_bar.dart';

part 'parts/scaffold_app_bar.dart';
part 'parts/scaffold_layouts_basic.dart';
part 'parts/scaffold_layouts_composite.dart';
part 'parts/scaffold_layouts_grid.dart';

/// Ready-made screen architectures supported by [ACUIScaffold].
enum ACUIScaffoldType {
  /// Basic scrollable content column.
  simple,

  /// Simple content plus an overlay drawer toggled from the app bar.
  withDrawer,

  /// Responsive wrapping grid of cards or widgets.
  dashboard,

  /// Centered, width-constrained form card.
  form,

  /// Lazy separated scrollable list.
  list,

  /// Two-column layout with a sidebar that collapses on mobile.
  split,

  /// Lazy grid gallery with aspect-ratio control.
  gallery,

  /// Reverse-ordered message list with optional header and input builders.
  chat,

  /// Separated feed list with optional load-more callback.
  feed,

  /// Scrollable column tuned for grouped settings sections.
  settings,
}

/// Complete screen layouts with common architectures built-in.
///
/// ACUIScaffold gives you 10 predefined layout types so you don't have to
/// build common screen patterns from scratch. Each type automatically handles
/// responsive behavior, app bar integration, and proper spacing.
///
/// ## What it does
///
/// Provides complete screen structure with optional app bar, drawer, bottom
/// navigation, and layout-specific configurations. Automatically adapts to
/// screen size using ACUIResponsive breakpoints.
///
/// ## Contract
///
/// **Required:**
/// - `type`: ACUIScaffoldType enum (which layout to use)
///
/// **Common optional (work for all types):**
/// - `title`: Screen title (creates default app bar if showAppBar: true)
/// - `appBar`: Custom app bar widget (overrides default)
/// - `drawer`: Side drawer widget
/// - `bottomNavigationBar`: Bottom navigation widget
/// - `child`: Single child widget (for simple/form/split types)
/// - `children`: List of widgets (for dashboard/list/gallery/feed types)
/// - `floatingActionButton`: FAB widget
/// - `backgroundColor`: Screen background color
/// - `padding`: Screen padding
/// - `showAppBar`: Whether to show app bar (default: true)
/// - `centerTitle`: Center the title in app bar (default: true)
/// - `leading`: App bar leading widget
/// - `actions`: App bar action buttons
/// - `onDrawerChanged`: Callback when drawer opens/closes
/// - `drawerWidth`: Custom drawer width
///
/// **Type-specific optional:**
/// - **Dashboard**: `dashboardColumns` (grid columns), `dashboardSpacing`
/// - **Split**: `sidebarWidth`, `sidebarContent`
/// - **Gallery**: `galleryColumns`, `gallerySpacing`, `galleryAspectRatio`
/// - **Form**: `formMaxWidth`, `formPadding`
/// - **Chat**: `chatInputBuilder`, `chatHeaderBuilder`
/// - **Feed**: `feedRefreshCallback`, `feedLoadMoreCallback`
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Simple content screen
/// ACUIScaffold(
///   type: ACUIScaffoldType.simple,
///   title: 'About',
///   child: Text('Welcome to my island!'),
/// )
///
/// // Dashboard with grid
/// ACUIScaffold(
///   type: ACUIScaffoldType.dashboard,
///   title: 'Dashboard',
///   children: [
///     ACUICard(child: Text('Card 1')),
///     ACUICard(child: Text('Card 2')),
///     ACUICard(child: Text('Card 3')),
///   ],
/// )
///
/// // List of items
/// ACUIScaffold(
///   type: ACUIScaffoldType.list,
///   title: 'Villagers',
///   children: villagers.map((v) => ListTile(title: Text(v.name))).toList(),
/// )
///
/// // Form screen
/// ACUIScaffold(
///   type: ACUIScaffoldType.form,
///   title: 'Edit Profile',
///   child: Column(
///     children: [
///       ACUITextField(placeholder: 'Name'),
///       SizedBox(height: 16),
///       ACUITextField(placeholder: 'Email'),
///       SizedBox(height: 24),
///       ACUIButton(onPressed: _save, child: Text('Save')),
///     ],
///   ),
/// )
/// ```
///
/// ## Scaffold type details
///
/// **Simple**: Basic scrollable content. Use for about pages, single articles.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.simple,
///   title: 'Terms of Service',
///   child: Text('Long text content...'),
/// )
/// ```
///
/// **WithDrawer**: Adds side navigation drawer. Good for main navigation.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.withDrawer,
///   title: 'Home',
///   drawer: ACUIDrawer(
///     header: Text('Menu'),
///     sections: [
///       ACUIDrawerSection(
///         items: [
///           ACUIDrawerItem(title: 'Home', onTap: () {}),
///           ACUIDrawerItem(title: 'Settings', onTap: () {}),
///         ],
///       ),
///     ],
///   ),
///   child: Center(child: Text('Main content')),
/// )
/// ```
///
/// **Dashboard**: Responsive grid layout. Perfect for admin panels, overviews.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.dashboard,
///   title: 'Dashboard',
///   dashboardColumns: 3, // On desktop
///   children: statsCards,
/// )
/// ```
///
/// **Form**: Centered container for forms. Auto-constrains width on large screens.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.form,
///   title: 'Login',
///   formMaxWidth: 400,
///   child: YourFormWidgets(),
/// )
/// ```
///
/// **List**: Full-height scrollable list. For any long list of items.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.list,
///   title: 'Messages',
///   children: messages.map((m) => MessageTile(m)).toList(),
/// )
/// ```
///
/// **Split**: Two-column layout with sidebar. Desktop-first, stacks on mobile.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.split,
///   title: 'Documentation',
///   sidebarWidth: 250,
///   sidebarContent: NavigationMenu(),
///   child: ArticleContent(),
/// )
/// ```
///
/// **Gallery**: Grid for images or items. Like your inventory display.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.gallery,
///   title: 'Photos',
///   galleryColumns: 3,
///   galleryAspectRatio: 1.0, // Square
///   children: photos.map((p) => Image.network(p.url)).toList(),
/// )
/// ```
///
/// **Chat**: Messaging interface with header and input area.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.chat,
///   title: 'Chat with Raymond',
///   chatHeaderBuilder: () => ChatHeader(),
///   chatInputBuilder: () => MessageInput(),
///   children: messages.map((m) => MessageBubble(m)).toList(),
/// )
/// ```
///
/// **Feed**: Social feed with optional pull-to-refresh.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.feed,
///   title: 'Feed',
///   feedRefreshCallback: _refresh,
///   children: posts.map((p) => PostCard(p)).toList(),
/// )
/// ```
///
/// **Settings**: Settings page with sectioned layout.
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.settings,
///   title: 'Settings',
///   children: [
///     SettingsSection(title: 'Account', items: []),
///     SettingsSection(title: 'Preferences', items: []),
///   ],
/// )
/// ```
///
/// ## Developer tips
///
/// **Responsive behavior**: All scaffolds automatically adapt:
/// - Mobile: Single column, stacked layouts
/// - Tablet: 2-3 columns for grids
/// - Desktop: Full multi-column layouts, split views
///
/// **Custom app bar**: Override default title app bar:
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.simple,
///   appBar: ACUIAppBar(
///     title: Text('Custom'),
///     actions: [IconButton(...)],
///   ),
///   child: Content(),
/// )
/// ```
///
/// **No app bar**: Hide app bar entirely:
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.simple,
///   showAppBar: false,
///   child: FullScreenContent(),
/// )
/// ```
///
/// **Combining features**: Use drawer + bottom nav together:
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.withDrawer,
///   title: 'Home',
///   drawer: ACUIDrawer(...),
///   bottomNavigationBar: ACUIBottomNavigationBar(...),
///   child: Content(),
/// )
/// ```
///
/// **Performance**: Scaffolds use standard Column/Row layouts - no performance
/// concerns. List-type scaffolds use ListView.builder internally for efficiency.
///
/// ## Common patterns
///
/// **Main app structure with navigation:**
/// ```dart
/// class HomePage extends StatefulWidget {
///   @override
///   State<HomePage> createState() => _HomePageState();
/// }
///
/// class _HomePageState extends State<HomePage> {
///   int _selectedTab = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIScaffold(
///       type: ACUIScaffoldType.withDrawer,
///       title: 'My App',
///       drawer: ACUIDrawer(
///         header: UserProfile(),
///         sections: [ACUIDrawerSection(items: drawerItems)],
///       ),
///       bottomNavigationBar: ACUIBottomNavigationBar(
///         currentIndex: _selectedTab,
///         onTap: (index) => setState(() => _selectedTab = index),
///         items: [
///           ACUIBottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
///           ACUIBottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
///         ],
///       ),
///       child: _buildContent(),
///     );
///   }
/// }
/// ```
///
/// **Admin dashboard:**
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.dashboard,
///   title: 'Admin Dashboard',
///   dashboardColumns: 4,
///   children: [
///     StatCard(title: 'Users', value: '1,234'),
///     StatCard(title: 'Revenue', value: '\$5,678'),
///     StatCard(title: 'Orders', value: '890'),
///     ChartCard(title: 'Growth', data: chartData),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUIAppBar`: Custom navigation bars
/// - `ACUIDrawer`: Side navigation drawers
/// - `ACUIBottomNavigationBar`: Bottom tab bars
/// - `ACUICard`: Dashboard cards and content containers
/// - `ACUIButton`: Floating action buttons
/// - All other ACUI widgets for content
///
/// ## Platform notes
///
/// - **Mobile**: Single-column layouts, drawers slide in
/// - **Tablet**: 2-3 column grids, split views where appropriate
/// - **Desktop**: Full multi-column layouts, permanent sidebars for split type
/// - **All platforms**: Responsive breakpoints at 600px and 900px
///
/// See `doc/components/navigation-and-pickers.md` for the full layout guide.
class ACUIScaffold extends StatefulWidget {
  const ACUIScaffold({
    required this.type,
    this.title,
    this.appBar,
    this.drawer,
    this.bottomNavigationBar,
    this.children = const [],
    this.child,
    this.floatingActionButton,
    this.backgroundColor,
    this.padding,
    this.showAppBar = true,
    this.centerTitle = true,
    this.leading,
    this.actions = const [],
    this.onDrawerChanged,
    this.drawerWidth,
    // Dashboard specific
    this.dashboardColumns,
    this.dashboardSpacing,
    // Split specific
    this.sidebarWidth,
    this.sidebarContent,
    // Gallery specific
    this.galleryColumns,
    this.gallerySpacing,
    this.galleryAspectRatio,
    // Form specific
    this.formMaxWidth,
    this.formPadding,
    // Chat specific
    this.chatInputBuilder,
    this.chatHeaderBuilder,
    // Feed specific
    this.feedRefreshCallback,
    this.feedLoadMoreCallback,
    super.key,
  });

  final ACUIScaffoldType type;
  final String? title;
  final Widget? appBar;
  final ACUIDrawer? drawer;
  final ACUIBottomNavigationBar? bottomNavigationBar;
  final List<Widget> children;
  final Widget? child;
  final Widget? floatingActionButton;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final bool showAppBar;
  final bool centerTitle;
  final Widget? leading;
  final List<Widget> actions;
  final ValueChanged<bool>? onDrawerChanged;
  final double? drawerWidth;

  // Dashboard configuration
  final int? dashboardColumns;
  final double? dashboardSpacing;

  // Split layout configuration
  final double? sidebarWidth;
  final Widget? sidebarContent;

  // Gallery configuration
  final int? galleryColumns;
  final double? gallerySpacing;
  final double? galleryAspectRatio;

  // Form configuration
  final double? formMaxWidth;
  final EdgeInsets? formPadding;

  // Chat configuration
  final Widget Function()? chatInputBuilder;
  final Widget Function()? chatHeaderBuilder;

  // Feed configuration
  final Future<void> Function()? feedRefreshCallback;
  final Future<void> Function()? feedLoadMoreCallback;

  @override
  State<ACUIScaffold> createState() => _ACUIScaffoldState();
}

class _ACUIScaffoldState extends State<ACUIScaffold> {
  bool _isDrawerOpen = false;

  void _toggleDrawer() {
    setState(() => _isDrawerOpen = !_isDrawerOpen);
    widget.onDrawerChanged?.call(_isDrawerOpen);
  }

  void _closeDrawer() {
    setState(() => _isDrawerOpen = false);
    widget.onDrawerChanged?.call(false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);
    final isTablet = ACUIResponsive.isTablet(context);
    final isDesktop = ACUIResponsive.isDesktop(context);

    return ColoredBox(
      color: widget.backgroundColor ?? theme.backgroundColor,
      child: Column(
        children: [
          if (widget.showAppBar)
            buildScaffoldAppBar(
              widget: widget,
              theme: theme,
              onToggleDrawer: _toggleDrawer,
            ),
          Expanded(
            child: buildScaffoldContent(
              context: context,
              widget: widget,
              isMobile: isMobile,
              isTablet: isTablet,
              isDesktop: isDesktop,
              isDrawerOpen: _isDrawerOpen,
              onCloseDrawer: _closeDrawer,
            ),
          ),
          if (widget.bottomNavigationBar != null) widget.bottomNavigationBar!,
        ],
      ),
    );
  }
}
