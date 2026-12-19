import 'package:flutter/widgets.dart';

import '../theme/acui_colors.dart';

/// Warm, soft shadows for the Animal Crossing / Animal Island aesthetic.
///
/// Shadows are always warm brown (`rgba(61, 52, 40, ...)`), never cold black.
/// The thick pixel-stacked 3D shadow (`0 Npx 0 0`) is reserved for the game
/// buttons, danger-primary buttons, inputs and switches.
class ACUIShadows {
  ACUIShadows._();

  /// Feather shadow `0 2px 4px rgba(61, 52, 40, 0.06)` — default/dashed buttons.
  static List<BoxShadow> get sm => [
    BoxShadow(
      color: ACUIColors.shadowWarm.withValues(alpha: 0.06),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  /// Base soft elevation `0 3px 10px rgba(61, 52, 40, 0.10)` — tooltips, cards.
  static List<BoxShadow> get md => [
    BoxShadow(
      color: ACUIColors.shadowWarm.withValues(alpha: 0.10),
      blurRadius: 10,
      offset: const Offset(0, 3),
    ),
  ];

  /// Larger soft elevation `0 8px 24px rgba(61, 52, 40, 0.14)`.
  static List<BoxShadow> get lg => [
    BoxShadow(
      color: ACUIColors.shadowWarm.withValues(alpha: 0.14),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  /// Modal / overlay shadow `0 18px 50px -12px rgba(0,0,0,0.25)`.
  static List<BoxShadow> get xl => [
    BoxShadow(
      color: const Color(0xFF000000).withValues(alpha: 0.25),
      blurRadius: 50,
      spreadRadius: -12,
      offset: const Offset(0, 18),
    ),
  ];

  /// Base alias for [md].
  static List<BoxShadow> get base => md;

  /// Warm notification shadow `0 6px 18px rgba(61, 52, 40, 0.14)`.
  static List<BoxShadow> get notification => [
    BoxShadow(
      color: ACUIColors.shadowWarm.withValues(alpha: 0.14),
      blurRadius: 18,
      offset: const Offset(0, 6),
    ),
  ];

  /// Selected tab shadow `0 3px 0 0 rgba(61, 52, 40, 0.08)`.
  static List<BoxShadow> get tabActive => [
    BoxShadow(
      color: ACUIColors.shadowWarm.withValues(alpha: 0.08),
      offset: const Offset(0, 3),
    ),
  ];

  /// Primary/danger button pixel-stacked 3D shadow at rest: `0 5px 0 0`.
  static List<BoxShadow> get islandButton => [
    const BoxShadow(color: ACUIColors.shadowButton, offset: Offset(0, 5)),
  ];

  /// Primary/danger button hover: `0 6px 0 0`.
  static List<BoxShadow> get islandButtonHover => [
    const BoxShadow(color: ACUIColors.shadowButton, offset: Offset(0, 6)),
  ];

  /// Primary/danger button pressed: `0 1px 0 0`.
  static List<BoxShadow> get islandButtonPressed => [
    const BoxShadow(color: ACUIColors.shadowButton, offset: Offset(0, 1)),
  ];

  /// Input 3D shadow (middle): `0 3px 0 0 #d4c9b4`.
  static List<BoxShadow> get islandInput => [
    const BoxShadow(color: ACUIColors.shadowInput, offset: Offset(0, 3)),
  ];

  /// Input 3D shadow (small): `0 2px 0 0 #d4c9b4`.
  static List<BoxShadow> get islandInputSmall => [
    const BoxShadow(color: ACUIColors.shadowInput, offset: Offset(0, 2)),
  ];

  /// Input 3D shadow (large): `0 4px 0 0 #d4c9b4`.
  static List<BoxShadow> get islandInputLarge => [
    const BoxShadow(color: ACUIColors.shadowInput, offset: Offset(0, 4)),
  ];

  /// Organic blob / island bubble shadow.
  static List<BoxShadow> get islandBlob => [
    BoxShadow(
      color: const Color(0xFF794F27).withValues(alpha: 0.14),
      blurRadius: 14,
      offset: const Offset(0, 4),
    ),
  ];

  /// 🎪 Custom shadow - warm brown by default.
  static List<BoxShadow> custom({
    double opacity = 0.08,
    double blurRadius = 8,
    double offsetX = 0,
    double offsetY = 4,
  }) {
    return [
      BoxShadow(
        color: ACUIColors.shadowWarm.withValues(alpha: opacity),
        blurRadius: blurRadius,
        offset: Offset(offsetX, offsetY),
      ),
    ];
  }

  /// No shadow.
  static List<BoxShadow> get none => [];
}
