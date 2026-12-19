part of '../acui_theme_presets.dart';

ACUIThemeData _presetMonochromatic({
  required Color baseColor,
  bool dark = false,
}) {
  final HSLColor hsl = HSLColor.fromColor(baseColor);

  if (dark) {
    return ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: hsl.withLightness(0.45).toColor(),
      secondaryColor: hsl.withLightness(0.35).toColor(),
      backgroundColor: hsl.withLightness(0.08).toColor(),
      surfaceColor: hsl.withLightness(0.12).toColor(),
      textColor: hsl.withLightness(0.95).toColor(),
      textSecondaryColor: hsl.withLightness(0.75).toColor(),
      borderColor: hsl.withLightness(0.20).toColor(),
      disabledColor: hsl.withLightness(0.18).toColor(),
      errorColor: const Color(0xFFE74C3C),
      successColor: hsl.withLightness(0.50).toColor(),
      warningColor: const Color(0xFFF39C12),
      infoColor: hsl.withLightness(0.55).toColor(),
    );
  }

  return ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: baseColor,
    secondaryColor: hsl.withLightness(0.35).toColor(),
    backgroundColor: hsl.withLightness(0.98).toColor(),
    surfaceColor: hsl.withLightness(0.95).toColor(),
    textColor: hsl.withLightness(0.15).toColor(),
    textSecondaryColor: hsl.withLightness(0.35).toColor(),
    borderColor: hsl.withLightness(0.80).toColor(),
    disabledColor: hsl.withLightness(0.75).toColor(),
    errorColor: const Color(0xFFE74C3C),
    successColor: hsl.withLightness(0.45).toColor(),
    warningColor: const Color(0xFFF39C12),
    infoColor: hsl.withLightness(0.50).toColor(),
  );
}

ACUIThemeData _presetHighContrast({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFFFFF00), // Bright yellow
      secondaryColor: Color(0xFF00FFFF), // Cyan
      backgroundColor: Color(0xFF000000),
      surfaceColor: Color(0xFF1A1A1A),
      textColor: Color(0xFFFFFFFF),
      textSecondaryColor: Color(0xFFE0E0E0),
      borderColor: Color(0xFFFFFFFF),
      disabledColor: Color(0xFF808080),
      errorColor: Color(0xFFFF0000),
      successColor: Color(0xFF00FF00),
      warningColor: Color(0xFFFFFF00),
      infoColor: Color(0xFF00FFFF),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF0000FF), // Bright blue
    secondaryColor: Color(0xFFFF00FF), // Magenta
    backgroundColor: Color(0xFFFFFFFF),
    surfaceColor: Color(0xFFF5F5F5),
    textColor: Color(0xFF000000),
    textSecondaryColor: Color(0xFF333333),
    borderColor: Color(0xFF000000),
    disabledColor: Color(0xFF808080),
    errorColor: Color(0xFFFF0000),
    successColor: Color(0xFF008000),
    warningColor: Color(0xFFFF8C00),
    infoColor: Color(0xFF0000FF),
  );
}

ACUIThemeData _presetPastel({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFB39DDB), // Pastel purple
      secondaryColor: Color(0xFF90CAF9), // Pastel blue
      backgroundColor: Color(0xFF1A1520),
      surfaceColor: Color(0xFF2A2530),
      textColor: Color(0xFFFFF5FF),
      textSecondaryColor: Color(0xFFE0D5E6),
      borderColor: Color(0xFF4A3A5A),
      disabledColor: Color(0xFF3A2A4A),
      errorColor: Color(0xFFEF9A9A),
      successColor: Color(0xFFA5D6A7),
      warningColor: Color(0xFFFFCC80),
      infoColor: Color(0xFF81D4FA),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFB39DDB), // Pastel purple
    secondaryColor: Color(0xFF90CAF9), // Pastel blue
    backgroundColor: Color(0xFFFFFAFF),
    surfaceColor: Color(0xFFFFF5FF),
    textColor: Color(0xFF3E2A4E),
    textSecondaryColor: Color(0xFF6D5A7D),
    borderColor: Color(0xFFE8D5F0),
    disabledColor: Color(0xFFD4C5E0),
    errorColor: Color(0xFFEF5350),
    successColor: Color(0xFF66BB6A),
    warningColor: Color(0xFFFFB74D),
    infoColor: Color(0xFF42A5F5),
  );
}

ACUIThemeData _presetVibrant({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFFF1744), // Vibrant red
      secondaryColor: Color(0xFF00E676), // Vibrant green
      backgroundColor: Color(0xFF1A0A0F),
      surfaceColor: Color(0xFF2A1A1F),
      textColor: Color(0xFFFFFFFF),
      textSecondaryColor: Color(0xFFE0C0D0),
      borderColor: Color(0xFF5A3A4A),
      disabledColor: Color(0xFF4A2A3A),
      errorColor: Color(0xFFFF1744),
      successColor: Color(0xFF00E676),
      warningColor: Color(0xFFFFEA00),
      infoColor: Color(0xFF00B0FF),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFFF1744), // Vibrant red
    secondaryColor: Color(0xFF00E676), // Vibrant green
    backgroundColor: Color(0xFFFFFAFC),
    surfaceColor: Color(0xFFFFF5F7),
    textColor: Color(0xFF1A0A0F),
    textSecondaryColor: Color(0xFF4A2A3A),
    borderColor: Color(0xFFFFB0C8),
    disabledColor: Color(0xFFE0A0B8),
    errorColor: Color(0xFFFF1744),
    successColor: Color(0xFF00C853),
    warningColor: Color(0xFFFFD600),
    infoColor: Color(0xFF0091EA),
  );
}
