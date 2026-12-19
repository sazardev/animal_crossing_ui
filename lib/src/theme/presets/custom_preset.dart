part of '../acui_theme_presets.dart';

ACUIThemeData _presetCustom({
  required Color primaryColor,
  Color? secondaryColor,
  Color? backgroundColor,
  Color? surfaceColor,
  Color? textColor,
  Color? textSecondaryColor,
  Color? borderColor,
  Color? disabledColor,
  Color? errorColor,
  Color? successColor,
  Color? warningColor,
  Color? infoColor,
  bool dark = false,
}) {
  final HSLColor primaryHsl = HSLColor.fromColor(primaryColor);

  // Generate harmonious colors based on primary color if not provided
  final defaultSecondary =
      secondaryColor ??
      primaryHsl.withHue((primaryHsl.hue + 30) % 360).toColor();

  if (dark) {
    return ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      secondaryColor: defaultSecondary,
      backgroundColor:
          backgroundColor ??
          primaryHsl.withLightness(0.08).withSaturation(0.2).toColor(),
      surfaceColor:
          surfaceColor ??
          primaryHsl.withLightness(0.12).withSaturation(0.2).toColor(),
      textColor: textColor ?? const Color(0xFFF0F0F0),
      textSecondaryColor: textSecondaryColor ?? const Color(0xFFC0C0C0),
      borderColor:
          borderColor ??
          primaryHsl.withLightness(0.20).withSaturation(0.3).toColor(),
      disabledColor: disabledColor ?? const Color(0xFF505050),
      errorColor: errorColor ?? const Color(0xFFE74C3C),
      successColor: successColor ?? const Color(0xFF27AE60),
      warningColor: warningColor ?? const Color(0xFFF39C12),
      infoColor: infoColor ?? const Color(0xFF3498DB),
    );
  }

  return ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: primaryColor,
    secondaryColor: defaultSecondary,
    backgroundColor:
        backgroundColor ??
        primaryHsl.withLightness(0.98).withSaturation(0.3).toColor(),
    surfaceColor:
        surfaceColor ??
        primaryHsl.withLightness(0.95).withSaturation(0.2).toColor(),
    textColor: textColor ?? const Color(0xFF2C3E50),
    textSecondaryColor: textSecondaryColor ?? const Color(0xFF7F8C8D),
    borderColor:
        borderColor ??
        primaryHsl.withLightness(0.80).withSaturation(0.4).toColor(),
    disabledColor: disabledColor ?? const Color(0xFFBDC3C7),
    errorColor: errorColor ?? const Color(0xFFE74C3C),
    successColor: successColor ?? const Color(0xFF27AE60),
    warningColor: warningColor ?? const Color(0xFFF39C12),
    infoColor: infoColor ?? const Color(0xFF3498DB),
  );
}
