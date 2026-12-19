part of '../acui_theme_presets.dart';

ACUIThemeData _presetSpring({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFFFB7C5), // Cherry blossom
      secondaryColor: Color(0xFF9ACD7B), // Spring green
      backgroundColor: Color(0xFF1F1A1F),
      surfaceColor: Color(0xFF2F2A2F),
      textColor: Color(0xFFFFF5F8),
      textSecondaryColor: Color(0xFFE6D0D5),
      borderColor: Color(0xFF5A4A5A),
      disabledColor: Color(0xFF4A3A4A),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFFB8E986),
      warningColor: Color(0xFFFFB6C1),
      infoColor: Color(0xFFB39DDB),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFFFB7C5), // Cherry blossom pink
    secondaryColor: Color(0xFF9ACD7B), // Fresh green
    backgroundColor: Color(0xFFFFFAFC),
    surfaceColor: Color(0xFFFFF5F7),
    textColor: Color(0xFF3E2A2E),
    textSecondaryColor: Color(0xFF6D5A5E),
    borderColor: Color(0xFFFFD5E0),
    disabledColor: Color(0xFFE6C5D0),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF82C46C),
    warningColor: Color(0xFFFFB6C1),
    infoColor: Color(0xFF9575CD),
  );
}

ACUIThemeData _presetSummer({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF00CED1), // Turquoise
      secondaryColor: Color(0xFFFFC107), // Sunny yellow
      backgroundColor: Color(0xFF0F1F1F),
      surfaceColor: Color(0xFF1F2F2F),
      textColor: Color(0xFFF0FFFF),
      textSecondaryColor: Color(0xFFC0E0E0),
      borderColor: Color(0xFF3A5A5A),
      disabledColor: Color(0xFF2A4A4A),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFF26C6DA),
      warningColor: Color(0xFFFFB300),
      infoColor: Color(0xFF0097A7),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF00CED1), // Tropical blue
    secondaryColor: Color(0xFFFFC107), // Sunny yellow
    backgroundColor: Color(0xFFF5FFFF),
    surfaceColor: Color(0xFFE0F7FA),
    textColor: Color(0xFF1A3E3E),
    textSecondaryColor: Color(0xFF4A6D6D),
    borderColor: Color(0xFFB0E5E8),
    disabledColor: Color(0xFFA0D5D8),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF00ACC1),
    warningColor: Color(0xFFFFB300),
    infoColor: Color(0xFF0097A7),
  );
}

ACUIThemeData _presetAutumn({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFD2691E), // Chocolate
      secondaryColor: Color(0xFFFF8C00), // Dark orange
      backgroundColor: Color(0xFF1F1610),
      surfaceColor: Color(0xFF2F2620),
      textColor: Color(0xFFFFF5E6),
      textSecondaryColor: Color(0xFFE6D5C0),
      borderColor: Color(0xFF5A4632),
      disabledColor: Color(0xFF4A3622),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFFE6A23C),
      warningColor: Color(0xFFD2691E),
      infoColor: Color(0xFF8D6E63),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFD2691E), // Autumn brown
    secondaryColor: Color(0xFFFF8C00), // Orange
    backgroundColor: Color(0xFFFFFAF0),
    surfaceColor: Color(0xFFFFF5E6),
    textColor: Color(0xFF3E2A16),
    textSecondaryColor: Color(0xFF6D5A46),
    borderColor: Color(0xFFFFD5A8),
    disabledColor: Color(0xFFE6C598),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFFCD853F),
    warningColor: Color(0xFFFF8C00),
    infoColor: Color(0xFF8D6E63),
  );
}

ACUIThemeData _presetWinter({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF5F9EA0), // Cadet blue
      secondaryColor: Color(0xFFE0F2F1), // Ice white
      backgroundColor: Color(0xFF0F1A1F),
      surfaceColor: Color(0xFF1F2A2F),
      textColor: Color(0xFFF0F8FF),
      textSecondaryColor: Color(0xFFC0D8E0),
      borderColor: Color(0xFF3A4A5A),
      disabledColor: Color(0xFF2A3A4A),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFF80CBC4),
      warningColor: Color(0xFF90CAF9),
      infoColor: Color(0xFF4FC3F7),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF5F9EA0), // Winter blue
    secondaryColor: Color(0xFFFFFFFF), // Snow white
    backgroundColor: Color(0xFFF8FCFF),
    surfaceColor: Color(0xFFFFFFFF),
    textColor: Color(0xFF1A2E3E),
    textSecondaryColor: Color(0xFF4A5E6D),
    borderColor: Color(0xFFB0C8D8),
    disabledColor: Color(0xFFA0B8C8),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF4DB6AC),
    warningColor: Color(0xFF64B5F6),
    infoColor: Color(0xFF29B6F6),
  );
}
