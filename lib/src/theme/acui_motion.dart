import 'package:flutter/widgets.dart';

/// Centralized motion tokens for Animal Crossing UI.
///
/// All interaction feedback uses `cubic-bezier(0.4, 0, 0.2, 1)` ([standard])
/// and durations between 0.15s and 0.35s.
abstract final class ACUIAnimations {
  /// Reference easing curve `cubic-bezier(0.4, 0, 0.2, 1)`.
  static const Curve standard = Cubic(0.4, 0, 0.2, 1);

  /// Drawer / sheet easing `cubic-bezier(0.2, 0, 0.2, 1)`.
  static const Curve drawer = Cubic(0.2, 0, 0.2, 1);

  static const Curve bounceIn = Curves.easeOutBack;
  static const Curve bounceOut = Curves.easeInBack;
  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;

  /// 0.15s — clear buttons, hover fades, fast state changes.
  static const Duration fast = Duration(milliseconds: 150);

  /// 0.25s — default interaction feedback.
  static const Duration normal = Duration(milliseconds: 250);

  /// 0.35s — cards, drawers, slow transitions.
  static const Duration slow = Duration(milliseconds: 350);

  static const Duration verySlow = Duration(milliseconds: 500);

  /// 0.6s — progress fills and checkbox splash.
  static const Duration progress = Duration(milliseconds: 600);

  /// 0.3s — expansion panels, zoom-in modals.
  static const Duration panel = Duration(milliseconds: 300);
}
