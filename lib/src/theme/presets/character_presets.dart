part of '../acui_theme_presets.dart';

ACUIThemeData _presetIsabelle({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFF4D03F), // Warm yellow
      secondaryColor: Color(0xFFFF9A76), // Coral
      backgroundColor: Color(0xFF2C2416),
      surfaceColor: Color(0xFF3D3424),
      textColor: Color(0xFFFFF8DC),
      textSecondaryColor: Color(0xFFD4C5A0),
      borderColor: Color(0xFF5A4E32),
      disabledColor: Color(0xFF4A4030),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFFB8E986),
      warningColor: Color(0xFFF39C12),
      infoColor: Color(0xFF5DADE2),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFF4D03F), // Isabelle's yellow
    secondaryColor: Color(0xFFFF9A76), // Coral accent
    backgroundColor: Color(0xFFFFFDF5),
    surfaceColor: Color(0xFFFFF9E6),
    textColor: Color(0xFF3E2723),
    textSecondaryColor: Color(0xFF6D4C41),
    borderColor: Color(0xFFE0D5B7),
    disabledColor: Color(0xFFD4C5A0),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF82C46C),
    warningColor: Color(0xFFF39C12),
    infoColor: Color(0xFF3498DB),
  );
}

ACUIThemeData _presetTomNook({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF6B8E23), // Olive green
      secondaryColor: Color(0xFF8B4513), // Saddle brown
      backgroundColor: Color(0xFF1A2F1A),
      surfaceColor: Color(0xFF2A3F2A),
      textColor: Color(0xFFF0E6D2),
      textSecondaryColor: Color(0xFFC4B5A0),
      borderColor: Color(0xFF3E5A3E),
      disabledColor: Color(0xFF334533),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFF9ACD7B),
      warningColor: Color(0xFFE67E22),
      infoColor: Color(0xFF5DADE2),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF6B8E23), // Tom Nook's green
    secondaryColor: Color(0xFF8B4513), // Brown accent
    backgroundColor: Color(0xFFF8F6F0),
    surfaceColor: Color(0xFFEDEBE0),
    textColor: Color(0xFF2C3E2C),
    textSecondaryColor: Color(0xFF556B55),
    borderColor: Color(0xFFC4D5B5),
    disabledColor: Color(0xFFB8C9A8),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF6BA539),
    warningColor: Color(0xFFE67E22),
    infoColor: Color(0xFF3498DB),
  );
}

ACUIThemeData _presetKkSlider({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF4A90E2), // Sky blue
      secondaryColor: Color(0xFFE8E8E8), // White accent
      backgroundColor: Color(0xFF1A1F2E),
      surfaceColor: Color(0xFF2A2F3E),
      textColor: Color(0xFFF0F4F8),
      textSecondaryColor: Color(0xFFC5D0DC),
      borderColor: Color(0xFF3E4A5E),
      disabledColor: Color(0xFF333845),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFF7ED6DF),
      warningColor: Color(0xFFF39C12),
      infoColor: Color(0xFF6C5CE7),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF4A90E2), // K.K.'s blue
    secondaryColor: Color(0xFFFFFFFF), // White accent
    backgroundColor: Color(0xFFF5F8FA),
    surfaceColor: Color(0xFFFFFFFF),
    textColor: Color(0xFF2C3E50),
    textSecondaryColor: Color(0xFF5A6C7D),
    borderColor: Color(0xFFBDC3C7),
    disabledColor: Color(0xFFD6DBDF),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF22A6B3),
    warningColor: Color(0xFFF39C12),
    infoColor: Color(0xFF6C5CE7),
  );
}

ACUIThemeData _presetCeleste({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFE91E63), // Pink
      secondaryColor: Color(0xFF9C27B0), // Purple
      backgroundColor: Color(0xFF1A0F1F),
      surfaceColor: Color(0xFF2A1F2F),
      textColor: Color(0xFFFFF0F5),
      textSecondaryColor: Color(0xFFE6C5D0),
      borderColor: Color(0xFF4E3A5E),
      disabledColor: Color(0xFF3E2A4E),
      errorColor: Color(0xFFFF5252),
      successColor: Color(0xFFBA68C8),
      warningColor: Color(0xFFFFAB40),
      infoColor: Color(0xFF7E57C2),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFE91E63), // Celeste's pink
    secondaryColor: Color(0xFF9C27B0), // Purple accent
    backgroundColor: Color(0xFFFFF5F8),
    surfaceColor: Color(0xFFFFF0F5),
    textColor: Color(0xFF3E1F2C),
    textSecondaryColor: Color(0xFF6D4C5A),
    borderColor: Color(0xFFE8B8D0),
    disabledColor: Color(0xFFD4A5B8),
    errorColor: Color(0xFFFF5252),
    successColor: Color(0xFFAB47BC),
    warningColor: Color(0xFFFFAB40),
    infoColor: Color(0xFF7E57C2),
  );
}

ACUIThemeData _presetBlathers({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF5F4B32), // Brown
      secondaryColor: Color(0xFF008B8B), // Dark teal
      backgroundColor: Color(0xFF1A1410),
      surfaceColor: Color(0xFF2A2420),
      textColor: Color(0xFFF5E6D3),
      textSecondaryColor: Color(0xFFD4C5B0),
      borderColor: Color(0xFF4A3A28),
      disabledColor: Color(0xFF3A2A18),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFF48C9B0),
      warningColor: Color(0xFFE67E22),
      infoColor: Color(0xFF5DADE2),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF5F4B32), // Blathers' brown
    secondaryColor: Color(0xFF008B8B), // Teal accent
    backgroundColor: Color(0xFFFAF7F0),
    surfaceColor: Color(0xFFF5E6D3),
    textColor: Color(0xFF2C2416),
    textSecondaryColor: Color(0xFF5A4A32),
    borderColor: Color(0xFFD4C5B0),
    disabledColor: Color(0xFFC4B5A0),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFF16A085),
    warningColor: Color(0xFFE67E22),
    infoColor: Color(0xFF3498DB),
  );
}

ACUIThemeData _presetTimmyTommy({bool dark = false}) {
  if (dark) {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFFFF8C42), // Orange
      secondaryColor: Color(0xFF4A9EE0), // Blue
      backgroundColor: Color(0xFF1F1A14),
      surfaceColor: Color(0xFF2F2A24),
      textColor: Color(0xFFFFF8F0),
      textSecondaryColor: Color(0xFFE6D5C0),
      borderColor: Color(0xFF5A4E42),
      disabledColor: Color(0xFF4A3E32),
      errorColor: Color(0xFFE74C3C),
      successColor: Color(0xFFFFA726),
      warningColor: Color(0xFFF39C12),
      infoColor: Color(0xFF42A5F5),
    );
  }
  return const ACUIThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFFF8C42), // Energetic orange
    secondaryColor: Color(0xFF4A9EE0), // Blue accent
    backgroundColor: Color(0xFFFFFAF5),
    surfaceColor: Color(0xFFFFF5E6),
    textColor: Color(0xFF3E2A1C),
    textSecondaryColor: Color(0xFF6D5A4C),
    borderColor: Color(0xFFFFD5B8),
    disabledColor: Color(0xFFE6C5A8),
    errorColor: Color(0xFFE74C3C),
    successColor: Color(0xFFFF7043),
    warningColor: Color(0xFFF39C12),
    infoColor: Color(0xFF1E88E5),
  );
}
