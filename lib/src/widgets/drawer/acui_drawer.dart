import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Navigation item for side drawer menus.
///
/// Represents a single tappable item in ACUIDrawer with title, optional subtitle,
/// icons, and selection state. Use with ACUIDrawerSection to organize items.
class ACUIDrawerItem {
  const ACUIDrawerItem({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.isSelected = false,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isSelected;
}

/// Group of related drawer items with optional section title.
///
/// Organizes ACUIDrawerItems into logical groups. Can show dividers between
/// sections for visual separation.
class ACUIDrawerSection {
  const ACUIDrawerSection({
    required this.items,
    this.title,
    this.showDivider = true,
  });

  final String? title;
  final List<ACUIDrawerItem> items;
  final bool showDivider;
}

/// Header widget for drawer - like your profile card.
///
/// Optional decorative header at the top of ACUIDrawer. Perfect for user info,
/// app branding, or any emphasized content.
class ACUIDrawerHeader extends StatelessWidget {
  const ACUIDrawerHeader({
    this.child,
    this.decoration,
    this.padding = const EdgeInsets.all(ACUISpacing.lg),
    this.margin = const EdgeInsets.only(bottom: ACUISpacing.md),
    super.key,
  });

  final Widget? child;
  final BoxDecoration? decoration;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      width: double.infinity,
      padding: padding,
      margin: margin,
      decoration:
          decoration ??
          BoxDecoration(
            color: theme.primaryColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          ),
      child: child,
    );
  }
}

/// Side navigation drawer like opening your NookPhone.
///
/// ACUIDrawer provides organized side navigation with sections, headers, and
/// footers. Slides in from the left side of the screen. Perfect for app-wide
/// navigation, settings access, or user profile.
///
/// ## What it does
///
/// Displays a vertical navigation panel with optional header, organized sections
/// of navigation items, and optional footer. Items can show selection state.
///
/// ## Contract
///
/// **All props optional:**
/// - `header`: Top widget (usually ACUIDrawerHeader or user profile)
/// - `sections`: List of ACUIDrawerSection for organized navigation
/// - `footer`: Bottom widget (version info, logout button, etc.)
/// - `width`: Drawer width in pixels (default: 280)
/// - `backgroundColor`: Drawer background (default: theme background)
/// - `elevation`: Shadow depth (default: 0 - flat design)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// ACUIScaffold(
///   type: ACUIScaffoldType.withDrawer,
///   drawer: ACUIDrawer(
///     header: ACUIDrawerHeader(
///       child: Column(
///         children: [
///           Text('My App', style: ACUITextStyles.headlineMedium),
///           Text('v1.0.0'),
///         ],
///       ),
///     ),
///     sections: [
///       ACUIDrawerSection(
///         items: [
///           ACUIDrawerItem(
///             title: 'Home',
///             leading: Icon(Icons.home),
///             isSelected: _page == 'home',
///             onTap: () => _navigateTo('home'),
///           ),
///           ACUIDrawerItem(
///             title: 'Profile',
///             leading: Icon(Icons.person),
///             isSelected: _page == 'profile',
///             onTap: () => _navigateTo('profile'),
///           ),
///         ],
///       ),
///       ACUIDrawerSection(
///         title: 'Settings',
///         items: [
///           ACUIDrawerItem(
///             title: 'Preferences',
///             onTap: () => _navigateTo('settings'),
///           ),
///         ],
///       ),
///     ],
///   ),
/// )
/// ```
///
/// See also: ACUIScaffold.withDrawer for complete drawer integration
class ACUIDrawer extends StatelessWidget {
  const ACUIDrawer({
    this.header,
    this.sections = const [],
    this.footer,
    this.width = 280,
    this.backgroundColor,
    this.elevation = 0,
    super.key,
  });

  final Widget? header;
  final List<ACUIDrawerSection> sections;
  final Widget? footer;
  final double width;
  final Color? backgroundColor;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.backgroundColor,
        boxShadow: elevation > 0
            ? [
                BoxShadow(
                  color: const Color(0x00000000).withValues(alpha: 0.1),
                  blurRadius: elevation,
                  offset: const Offset(2, 0),
                ),
              ]
            : null,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (header != null) header!,
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: ACUISpacing.md,
                  vertical: ACUISpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (int i = 0; i < sections.length; i++) ...[
                      _buildSection(context, sections[i]),
                      if (i < sections.length - 1 && sections[i].showDivider)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: ACUISpacing.sm,
                          ),
                          child: Container(
                            height: 1,
                            color: theme.textColor.withValues(alpha: 0.1),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
            if (footer != null)
              Padding(
                padding: const EdgeInsets.all(ACUISpacing.md),
                child: footer!,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, ACUIDrawerSection section) {
    final theme = ACUITheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (section.title != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ACUISpacing.sm,
              vertical: ACUISpacing.xs,
            ),
            child: Text(
              section.title!,
              style: ACUITextStyles.labelSmall.copyWith(
                color: theme.textColor.withValues(alpha: 0.6),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: ACUISpacing.xs),
        ],
        ...section.items.map((item) => _buildItem(context, item)),
      ],
    );
  }

  Widget _buildItem(BuildContext context, ACUIDrawerItem item) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: ACUISpacing.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: ACUISpacing.md,
          vertical: ACUISpacing.sm,
        ),
        decoration: BoxDecoration(
          color: item.isSelected
              ? theme.primaryColor.withValues(alpha: 0.15)
              : const Color(0x00000000),
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        ),
        child: Row(
          children: [
            if (item.leading != null) ...[
              item.leading!,
              const SizedBox(width: ACUISpacing.sm),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: item.isSelected
                          ? theme.primaryColor
                          : theme.textColor,
                      fontWeight: item.isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  if (item.subtitle != null) ...[
                    const SizedBox(height: ACUISpacing.xxs),
                    Text(
                      item.subtitle!,
                      style: ACUITextStyles.bodySmall.copyWith(
                        color: theme.textColor.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (item.trailing != null) ...[
              const SizedBox(width: ACUISpacing.sm),
              item.trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

/// 🎭 Show drawer from the left with animation
Future<void> showACUIDrawer({
  required BuildContext context,
  required Widget drawer,
  bool barrierDismissible = true,
  Color? barrierColor,
}) {
  return Navigator.of(context).push(
    PageRouteBuilder(
      opaque: false,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? const Color(0x00000000).withValues(alpha: 0.5),
      pageBuilder: (context, animation, secondaryAnimation) {
        return _DrawerOverlay(animation: animation, child: drawer);
      },
    ),
  );
}

class _DrawerOverlay extends StatelessWidget {
  const _DrawerOverlay({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        color: const Color(0x00000000),
        child: Stack(
          children: [
            // Clickable background to close
            Positioned.fill(
              child: GestureDetector(onTap: () => Navigator.of(context).pop()),
            ),
            // Drawer sliding in
            SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(-1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeOut),
                  ),
              child: GestureDetector(
                onTap: () {}, // Prevent tap from closing drawer
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
