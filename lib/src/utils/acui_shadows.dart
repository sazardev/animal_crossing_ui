import 'package:flutter/widgets.dart';

/// 🌥️ Soft shadows for Animal Crossing UI!
///
/// Even though we love flat design, sometimes a tiny bit of shadow
/// helps things float like balloons! These are SUPER subtle -
/// Tom Nook approved! 🦝✨
class ACUIShadows {
  ACUIShadows._();

  /// 🪶 Feather-light shadow - barely there!
  /// Perfect for cards that need just a hint of depth.
  static List<BoxShadow> get sm => [
    BoxShadow(
      color: const Color(0x00000000).withValues(alpha: 0.03),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  /// 🎈 Light shadow - like a floating balloon!
  /// Great for buttons and interactive elements.
  static List<BoxShadow> get md => [
    BoxShadow(
      color: const Color(0x00000000).withValues(alpha: 0.05),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  /// ☁️ Medium shadow - soft cloud vibes!
  /// Nice for modals and overlays.
  static List<BoxShadow> get lg => [
    BoxShadow(
      color: const Color(0x00000000).withValues(alpha: 0.08),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  /// 🌟 Strong shadow - for special moments!
  /// Use sparingly, like finding a rare fish!
  static List<BoxShadow> get xl => [
    BoxShadow(
      color: const Color(0x00000000).withValues(alpha: 0.12),
      blurRadius: 24,
      offset: const Offset(0, 12),
    ),
  ];

  /// 🎪 Custom shadow - make it your own!
  ///
  /// Example:
  /// ```dart
  /// ACUIShadows.custom(
  ///   opacity: 0.1,      // How dark? (0.0 to 1.0)
  ///   blurRadius: 20,    // How blurry?
  ///   offsetY: 10,       // How far down?
  /// );
  /// ```
  static List<BoxShadow> custom({
    double opacity = 0.05,
    double blurRadius = 8,
    double offsetX = 0,
    double offsetY = 4,
  }) {
    return [
      BoxShadow(
        color: const Color(0x00000000).withValues(alpha: opacity),
        blurRadius: blurRadius,
        offset: Offset(offsetX, offsetY),
      ),
    ];
  }

  /// 🚫 No shadow - pure flat design!
  static List<BoxShadow> get none => [];
}
