import 'dart:ui';

/// Color manipulation helpers used across the design system.
Color acuiDarken(Color color, double amount) =>
    Color.lerp(color, const Color(0xFF000000), amount)!;

Color acuiLighten(Color color, double amount) =>
    Color.lerp(color, const Color(0xFFFFFFFF), amount)!;

Color acuiWithOpacity(Color color, double opacity) =>
    color.withValues(alpha: opacity);

/// Returns `true` when [color] is light enough to require dark foreground ink.
bool isLightIslandColor(Color color) => color.computeLuminance() > 0.45;

/// WCAG relative contrast ratio between two colors (1.0–21.0).
double acuiContrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final lighter = la > lb ? la : lb;
  final darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

/// Picks the foreground between [light] and [dark] with the higher contrast
/// ratio against [background]. Keeps component text readable on arbitrary
/// custom fills (e.g. yellow confirm buttons or user-supplied button colors).
Color acuiForegroundOn(
  Color background, {
  Color light = const Color(0xFFFFFFFF),
  Color dark = const Color(0xFF2B2620),
}) {
  return acuiContrastRatio(background, light) >=
          acuiContrastRatio(background, dark)
      ? light
      : dark;
}
