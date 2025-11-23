import 'package:flutter/widgets.dart';

/// 🏝️ Island-sized responsiveness helper!
///
/// Just like how your island looks different on a phone vs a big TV,
/// this helper makes your app adapt to any screen size - from pocket-sized
/// to television-sized! 📱➡️🖥️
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
