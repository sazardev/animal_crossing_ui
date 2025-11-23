import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_responsive.dart';
import '../app_bar/acui_app_bar.dart';
import '../drawer/acui_drawer.dart';
import '../navigation/acui_bottom_navigation_bar.dart';
import '../cards/acui_card.dart';

/// Predefined screen layout architectures for common use cases.
///
/// These scaffold types provide instant structure for your screens without
/// having to build layout logic from scratch. Like choosing a house layout
/// from Tom Nook's catalog.
///
/// Available layouts:
/// - `simple`: Basic scrollable content with optional app bar
/// - `withDrawer`: Side navigation drawer + content
/// - `dashboard`: Responsive grid for cards/widgets
/// - `form`: Centered form container
/// - `list`: Full-height scrollable list
/// - `split`: Two-column (sidebar + main content)
/// - `gallery`: Image/item grid layout
/// - `chat`: Messaging interface
/// - `feed`: Social media feed style
/// - `settings`: Settings page with sections
enum ACUIScaffoldType {
  simple,
  withDrawer,
  dashboard,
  form,
  list,
  split,
  gallery,
  chat,
  feed,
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
///     items: [
///       ACUIDrawerItem(title: 'Home', onTap: () {}),
///       ACUIDrawerItem(title: 'Settings', onTap: () {}),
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
///         items: drawerItems,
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
/// See also: SCAFFOLDS_GUIDE.md for detailed examples of each type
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

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);
    final isTablet = ACUIResponsive.isTablet(context);
    final isDesktop = ACUIResponsive.isDesktop(context);

    return Container(
      color: widget.backgroundColor ?? theme.backgroundColor,
      child: Column(
        children: [
          // App Bar (if enabled)
          if (widget.showAppBar) _buildAppBar(context, theme),

          // Main Content
          Expanded(
            child: _buildContent(context, theme, isMobile, isTablet, isDesktop),
          ),

          // Bottom Navigation (if provided)
          if (widget.bottomNavigationBar != null) widget.bottomNavigationBar!,
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ACUIThemeData theme) {
    if (widget.appBar != null) return widget.appBar!;

    return ACUIAppBar(
      leading:
          widget.leading ??
          (widget.drawer != null
              ? GestureDetector(
                  onTap: () {
                    setState(() => _isDrawerOpen = !_isDrawerOpen);
                    widget.onDrawerChanged?.call(_isDrawerOpen);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(ACUISpacing.sm),
                    child: const Text('☰', style: TextStyle(fontSize: 24)),
                  ),
                )
              : null),
      title: widget.title != null
          ? Text(
              widget.title!,
              style: ACUITextStyles.headlineSmall.copyWith(
                color: theme.textColor,
              ),
            )
          : null,
      actions: widget.actions,
      backgroundColor: theme.surfaceColor,
    );
  }

  Widget _buildContent(
    BuildContext context,
    ACUIThemeData theme,
    bool isMobile,
    bool isTablet,
    bool isDesktop,
  ) {
    Widget content;

    switch (widget.type) {
      case ACUIScaffoldType.simple:
        content = _buildSimpleLayout();
        break;
      case ACUIScaffoldType.withDrawer:
        content = _buildWithDrawerLayout();
        break;
      case ACUIScaffoldType.dashboard:
        content = _buildDashboardLayout(isMobile, isTablet, isDesktop);
        break;
      case ACUIScaffoldType.form:
        content = _buildFormLayout();
        break;
      case ACUIScaffoldType.list:
        content = _buildListLayout();
        break;
      case ACUIScaffoldType.split:
        content = _buildSplitLayout(isMobile);
        break;
      case ACUIScaffoldType.gallery:
        content = _buildGalleryLayout(isMobile, isTablet, isDesktop);
        break;
      case ACUIScaffoldType.chat:
        content = _buildChatLayout();
        break;
      case ACUIScaffoldType.feed:
        content = _buildFeedLayout();
        break;
      case ACUIScaffoldType.settings:
        content = _buildSettingsLayout();
        break;
    }

    // Add floating action button if provided
    if (widget.floatingActionButton != null) {
      content = Stack(
        children: [
          content,
          Positioned(
            right: ACUISpacing.lg,
            bottom: ACUISpacing.lg,
            child: widget.floatingActionButton!,
          ),
        ],
      );
    }

    return content;
  }

  // 📱 Simple Layout - Just content, nice and clean
  Widget _buildSimpleLayout() {
    return SingleChildScrollView(
      padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: widget.child ?? Column(children: widget.children),
    );
  }

  // 🗂️ With Drawer Layout - Side navigation
  Widget _buildWithDrawerLayout() {
    return Stack(
      children: [
        // Main content
        Padding(
          padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
          child: widget.child ?? Column(children: widget.children),
        ),

        // Drawer overlay
        if (_isDrawerOpen && widget.drawer != null)
          GestureDetector(
            onTap: () {
              setState(() => _isDrawerOpen = false);
              widget.onDrawerChanged?.call(false);
            },
            child: Container(
              color: const Color(0x80000000),
              child: Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () {}, // Prevent closing when tapping drawer
                  child: widget.drawer!,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // 📊 Dashboard Layout - Grid of cards
  Widget _buildDashboardLayout(bool isMobile, bool isTablet, bool isDesktop) {
    final columns =
        widget.dashboardColumns ??
        (isDesktop ? 4 : (isTablet ? 3 : (isMobile ? 2 : 2)));
    final spacing = widget.dashboardSpacing ?? ACUISpacing.md;

    return SingleChildScrollView(
      padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: widget.children.map((child) {
          final width =
              (MediaQuery.of(context).size.width -
                  (widget.padding?.horizontal ?? ACUISpacing.lg * 2) -
                  (spacing * (columns - 1))) /
              columns;
          return SizedBox(width: width, child: child);
        }).toList(),
      ),
    );
  }

  // 📝 Form Layout - Centered card with form
  Widget _buildFormLayout() {
    final maxWidth = widget.formMaxWidth ?? 500.0;
    final formPadding =
        widget.formPadding ?? const EdgeInsets.all(ACUISpacing.lg);

    return Center(
      child: SingleChildScrollView(
        padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: ACUICard(
            padding: formPadding,
            child: widget.child ?? Column(children: widget.children),
          ),
        ),
      ),
    );
  }

  // 📋 List Layout - Full-height scrollable list
  Widget _buildListLayout() {
    return ListView.separated(
      padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
      itemCount: widget.children.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: ACUISpacing.sm),
      itemBuilder: (context, index) => widget.children[index],
    );
  }

  // 🎮 Split Layout - Sidebar + Content
  Widget _buildSplitLayout(bool isMobile) {
    final sidebarWidth = widget.sidebarWidth ?? 280.0;

    if (isMobile) {
      // On mobile, show as tabs or stack
      return _buildSimpleLayout();
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sidebar
        if (widget.sidebarContent != null)
          SizedBox(width: sidebarWidth, child: widget.sidebarContent!),
        if (widget.sidebarContent != null)
          const SizedBox(width: ACUISpacing.md),

        // Main content
        Expanded(
          child: SingleChildScrollView(
            padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
            child: widget.child ?? Column(children: widget.children),
          ),
        ),
      ],
    );
  }

  // 🖼️ Gallery Layout - Grid of images/items
  Widget _buildGalleryLayout(bool isMobile, bool isTablet, bool isDesktop) {
    final columns =
        widget.galleryColumns ??
        (isDesktop ? 5 : (isTablet ? 4 : (isMobile ? 3 : 3)));
    final spacing = widget.gallerySpacing ?? ACUISpacing.sm;
    final aspectRatio = widget.galleryAspectRatio ?? 1.0;

    return GridView.builder(
      padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: aspectRatio,
      ),
      itemCount: widget.children.length,
      itemBuilder: (context, index) => widget.children[index],
    );
  }

  // 💬 Chat Layout - Messages + Input
  Widget _buildChatLayout() {
    return Column(
      children: [
        // Chat header (optional)
        if (widget.chatHeaderBuilder != null) widget.chatHeaderBuilder!(),

        // Messages list
        Expanded(
          child: ListView.builder(
            padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.md),
            reverse: true,
            itemCount: widget.children.length,
            itemBuilder: (context, index) =>
                widget.children[widget.children.length - 1 - index],
          ),
        ),

        // Input area
        if (widget.chatInputBuilder != null) widget.chatInputBuilder!(),
      ],
    );
  }

  // 📰 Feed Layout - Social media style feed
  Widget _buildFeedLayout() {
    return ListView.separated(
      padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.md),
      itemCount: widget.children.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: ACUISpacing.md),
      itemBuilder: (context, index) {
        // Load more when reaching near end
        if (index == widget.children.length - 2) {
          widget.feedLoadMoreCallback?.call();
        }
        return widget.children[index];
      },
    );
  }

  // ⚙️ Settings Layout - Grouped settings sections
  Widget _buildSettingsLayout() {
    return SingleChildScrollView(
      padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: widget.children.map((child) {
          return Padding(
            padding: const EdgeInsets.only(bottom: ACUISpacing.md),
            child: child,
          );
        }).toList(),
      ),
    );
  }
}
