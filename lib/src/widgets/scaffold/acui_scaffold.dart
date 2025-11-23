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

/// 🏗️ Scaffold layout types - different screen architectures!
enum ACUIScaffoldType {
  /// 📱 Simple - Just content with optional app bar
  simple,

  /// 🗂️ WithDrawer - Content with side drawer navigation
  withDrawer,

  /// 📊 Dashboard - Grid layout for cards and widgets
  dashboard,

  /// 📝 Form - Centered form layout with card container
  form,

  /// 📋 List - Full-height scrollable list
  list,

  /// 🎮 Split - Two-column layout (sidebar + content)
  split,

  /// 🖼️ Gallery - Grid gallery for images/items
  gallery,

  /// 💬 Chat - Chat-like interface with messages
  chat,

  /// 📰 Feed - Social media feed style
  feed,

  /// ⚙️ Settings - Settings page with sections
  settings,
}

/// 🏗️ A super flexible scaffold widget with Animal Crossing style!
///
/// Pre-built screen layouts that are easy to use and customize.
/// Perfect for quickly building common screen types! 🎨
///
/// Example:
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.dashboard,
///   title: 'Mi Isla',
///   children: [
///     ACUICard(child: Text('Widget 1')),
///     ACUICard(child: Text('Widget 2')),
///   ],
/// )
/// ```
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
