import 'package:flutter/widgets.dart';

/// Responsive design helper that adapts to screen sizes.
///
/// ACUIResponsive provides breakpoints and utilities for building responsive
/// UIs that work on mobile (phones), tablet, and desktop screens. Like how
/// your island looks different depending on how you're viewing it.
///
/// ## What it does
///
/// Defines three breakpoints (mobile < 600px, tablet 600-1200px, desktop > 1200px)
/// and provides helper methods to query screen size, pick responsive values,
/// and get responsive spacing.
///
/// ## Contract
///
/// **Breakpoints:**
/// - Mobile: width < 600px
/// - Tablet: width >= 600px and < 1200px
/// - Desktop: width >= 1200px
///
/// **Static methods:**
/// - `isMobile(context)`: Returns true if mobile screen
/// - `isTablet(context)`: Returns true if tablet screen
/// - `isDesktop(context)`: Returns true if desktop screen
/// - `value<T>(context, mobile, tablet?, desktop?)`: Pick value based on screen size
/// - `padding(context)`: Get responsive padding (16/24/32px)
/// - `width(context)`: Get screen width in pixels
/// - `height(context)`: Get screen height in pixels
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Check screen size
/// if (ACUIResponsive.isMobile(context)) {
///   // Show mobile layout
/// } else {
///   // Show desktop layout
/// }
///
/// // Pick responsive value
/// final columns = ACUIResponsive.value<int>(
///   context: context,
///   mobile: 1,
///   tablet: 2,
///   desktop: 3,
/// );
///
/// // Get responsive padding
/// Padding(
///   padding: ACUIResponsive.padding(context), // 16/24/32px
///   child: YourWidget(),
/// )
///
/// // Get screen dimensions
/// final screenWidth = ACUIResponsive.width(context);
/// final screenHeight = ACUIResponsive.height(context);
/// ```
///
/// ## Developer tips
///
/// **Responsive layouts:** Use value() to adapt any property:
/// ```dart
/// Column(
///   children: [
///     Text(
///       'Title',
///       style: TextStyle(
///         fontSize: ACUIResponsive.value<double>(
///           context: context,
///           mobile: 20,
///           tablet: 24,
///           desktop: 28,
///         ),
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Conditional widgets:** Show/hide based on screen size:
/// ```dart
/// Row(
///   children: [
///     if (ACUIResponsive.isDesktop(context))
///       Sidebar(),
///     Expanded(child: MainContent()),
///     if (ACUIResponsive.isDesktop(context))
///       RightPanel(),
///   ],
/// )
/// ```
///
/// **Responsive grids:** Change column count:
/// ```dart
/// GridView.count(
///   crossAxisCount: ACUIResponsive.value<int>(
///     context: context,
///     mobile: 2,
///     tablet: 3,
///     desktop: 4,
///   ),
///   children: items,
/// )
/// ```
///
/// **Optional fallback:** If tablet/desktop not provided, uses mobile value:
/// ```dart
/// // Desktop will use mobile value (14.0)
/// final size = ACUIResponsive.value<double>(
///   context: context,
///   mobile: 14.0,
///   tablet: 16.0,
///   // desktop not provided
/// );
/// ```
///
/// **Performance:** All methods use MediaQuery - rebuilds when screen size changes.
///
/// ## Common patterns
///
/// **Adaptive columns:**
/// ```dart
/// Widget build(BuildContext context) {
///   final isMobile = ACUIResponsive.isMobile(context);
///
///   return isMobile
///       ? Column(children: [...])
///       : Row(children: [...]);
/// }
/// ```
///
/// **Responsive dashboard:**
/// ```dart
/// GridView.count(
///   crossAxisCount: ACUIResponsive.value<int>(
///     context: context,
///     mobile: 1,
///     tablet: 2,
///     desktop: 3,
///   ),
///   childAspectRatio: ACUIResponsive.value<double>(
///     context: context,
///     mobile: 1.5,
///     tablet: 1.2,
///     desktop: 1.0,
///   ),
///   children: dashboardCards,
/// )
/// ```
///
/// **Responsive spacing:**
/// ```dart
/// Padding(
///   padding: EdgeInsets.symmetric(
///     horizontal: ACUIResponsive.value<double>(
///       context: context,
///       mobile: 16,
///       tablet: 32,
///       desktop: 64,
///     ),
///   ),
///   child: Content(),
/// )
/// ```
///
/// ## Composition
///
/// Used internally by:
/// - `ACUIScaffold`: Adapts layouts based on screen size
/// - Various ACUI components for responsive behavior
///
/// ## Platform notes
///
/// - **All platforms:** Works consistently everywhere
/// - **Web:** Detects browser window size
/// - **Desktop:** Detects app window size
/// - **Mobile:** Detects device screen size
/// - **Rotation:** Automatically updates when device rotates
///
/// See also: MediaQuery for advanced screen queries, LayoutBuilder for constraint-based layouts
class ACUIResponsive {
  ACUIResponsive._();

  /// 📏 Screen size breakpoints - just like island plot sizes!
  static const double mobileBreakpoint = 600.0; // Phone-sized island
  static const double tabletBreakpoint = 900.0; // Tablet-sized island
  static const double desktopBreakpoint = 1200.0; // Desktop-sized island

  /// 📱 Is this a phone-sized screen? Perfect for on-the-go island management!
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  /// 📔 Is this a tablet-sized screen? Great for comfy couch gaming!
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < desktopBreakpoint;
  }

  /// 🖥️ Is this a desktop-sized screen? Maximum island viewing pleasure!
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktopBreakpoint;
  }

  /// 🎯 Pick the right value for your screen size!
  ///
  /// Example:
  /// ```dart
  /// final fontSize = ACUIResponsive.value(
  ///   context: context,
  ///   mobile: 14.0,    // Cozy text for phones
  ///   tablet: 16.0,    // Comfy text for tablets
  ///   desktop: 18.0,   // Big text for desktops
  /// );
  /// ```
  static T value<T>({
    required BuildContext context,
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    }
    if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  /// 📐 Get responsive padding - adjusts to screen size automatically!
  static EdgeInsets padding(BuildContext context) {
    return EdgeInsets.all(
      value(context: context, mobile: 16.0, tablet: 24.0, desktop: 32.0),
    );
  }

  /// 📊 Get the screen width - know your island size!
  static double width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// 📏 Get the screen height - from sea level to sky!
  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}
