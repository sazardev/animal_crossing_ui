/// Spacing constants for Animal Crossing UI.
///
/// The legacy 8px scale (xxs..xxxl) is preserved for backwards compatibility.
/// The reference island tokens are available under `ref*` (4/8/12/16/24).
class ACUISpacing {
  ACUISpacing._();

  // Base spacing unit
  static const double unit = 8.0;

  // Common spacing values (legacy 8px scale)
  static const double xxs = unit * 0.5; // 4
  static const double xs = unit; // 8
  static const double sm = unit * 1.5; // 12
  static const double md = unit * 2; // 16
  static const double lg = unit * 3; // 24
  static const double xl = unit * 4; // 32
  static const double xxl = unit * 6; // 48
  static const double xxxl = unit * 8; // 64

  // Reference island scale (xs=4, sm=8, md=12, lg=16, xl=24)
  static const double refXS = 4.0;
  static const double refSM = 8.0;
  static const double refMD = 12.0;
  static const double refLG = 16.0;
  static const double refXL = 24.0;

  // Padding presets
  static const double paddingXS = xs;
  static const double paddingSM = sm;
  static const double paddingMD = md;
  static const double paddingLG = lg;
  static const double paddingXL = xl;

  // Margin presets
  static const double marginXS = xs;
  static const double marginSM = sm;
  static const double marginMD = md;
  static const double marginLG = lg;
  static const double marginXL = xl;

  // Gap presets for Flex layouts
  static const double gapXS = xs;
  static const double gapSM = sm;
  static const double gapMD = md;
  static const double gapLG = lg;
  static const double gapXL = xl;
}
