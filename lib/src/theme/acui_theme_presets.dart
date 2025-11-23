import 'package:flutter/widgets.dart';
import 'acui_theme_data.dart';

/// Predefined theme presets inspired by Animal Crossing characters and aesthetics.
/// Provides both static presets for ease of use and dynamic customization options.
class ACUIThemePresets {
  ACUIThemePresets._();

  // ============================================================================
  // CHARACTER-THEMED PALETTES
  // ============================================================================

  /// Isabelle Theme - Cheerful yellow and warm tones
  /// Perfect for friendly, welcoming interfaces
  static ACUIThemeData isabelle({bool dark = false}) {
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

  /// Tom Nook Theme - Professional green and brown tones
  /// Ideal for business-like, trustworthy interfaces
  static ACUIThemeData tomNook({bool dark = false}) {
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

  /// K.K. Slider Theme - Musical blue and white tones
  /// Great for creative, artistic interfaces
  static ACUIThemeData kkSlider({bool dark = false}) {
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

  /// Celeste Theme - Starry pink and purple tones
  /// Perfect for dreamy, whimsical interfaces
  static ACUIThemeData celeste({bool dark = false}) {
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

  /// Blathers Theme - Scholarly brown and teal tones
  /// Ideal for educational, knowledge-focused interfaces
  static ACUIThemeData blathers({bool dark = false}) {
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

  /// Timmy & Tommy Theme - Energetic orange and blue tones
  /// Great for retail, shopping interfaces
  static ACUIThemeData timmyTommy({bool dark = false}) {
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

  // ============================================================================
  // SEASONAL THEMES
  // ============================================================================

  /// Spring Theme - Cherry blossom and fresh green tones
  static ACUIThemeData spring({bool dark = false}) {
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

  /// Summer Theme - Tropical blue and sunny yellow tones
  static ACUIThemeData summer({bool dark = false}) {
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

  /// Autumn Theme - Warm orange and brown tones
  static ACUIThemeData autumn({bool dark = false}) {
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

  /// Winter Theme - Cool blue and white tones
  static ACUIThemeData winter({bool dark = false}) {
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

  // ============================================================================
  // UTILITY THEMES
  // ============================================================================

  /// Monochromatic Theme - Single color variations
  /// Create a cohesive monochromatic palette from a base color
  static ACUIThemeData monochromatic({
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

  /// High Contrast Theme - Maximum readability
  static ACUIThemeData highContrast({bool dark = false}) {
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

  /// Pastel Theme - Soft, gentle colors
  static ACUIThemeData pastel({bool dark = false}) {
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

  /// Vibrant Theme - Bold, energetic colors
  static ACUIThemeData vibrant({bool dark = false}) {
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

  // ============================================================================
  // CUSTOM THEME BUILDER
  // ============================================================================

  /// Create a custom theme with full control over all colors
  /// Perfect for dynamic theme generation based on user preferences
  static ACUIThemeData custom({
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

  // ============================================================================
  // THEME LISTS FOR UI PICKERS
  // ============================================================================

  /// All available character themes
  static const List<String> characterThemes = [
    'isabelle',
    'tomNook',
    'kkSlider',
    'celeste',
    'blathers',
    'timmyTommy',
  ];

  /// All available seasonal themes
  static const List<String> seasonalThemes = [
    'spring',
    'summer',
    'autumn',
    'winter',
  ];

  /// All available utility themes
  static const List<String> utilityThemes = [
    'pastel',
    'vibrant',
    'highContrast',
  ];

  /// Get theme by name
  static ACUIThemeData getTheme(String name, {bool dark = false}) {
    switch (name) {
      // Characters
      case 'isabelle':
        return isabelle(dark: dark);
      case 'tomNook':
        return tomNook(dark: dark);
      case 'kkSlider':
        return kkSlider(dark: dark);
      case 'celeste':
        return celeste(dark: dark);
      case 'blathers':
        return blathers(dark: dark);
      case 'timmyTommy':
        return timmyTommy(dark: dark);
      // Seasons
      case 'spring':
        return spring(dark: dark);
      case 'summer':
        return summer(dark: dark);
      case 'autumn':
        return autumn(dark: dark);
      case 'winter':
        return winter(dark: dark);
      // Utility
      case 'pastel':
        return pastel(dark: dark);
      case 'vibrant':
        return vibrant(dark: dark);
      case 'highContrast':
        return highContrast(dark: dark);
      // Default
      default:
        return dark ? ACUIThemeData.dark() : ACUIThemeData.light();
    }
  }

  /// Get display name for theme
  static String getThemeDisplayName(String name) {
    switch (name) {
      case 'isabelle':
        return 'Isabelle 🐶';
      case 'tomNook':
        return 'Tom Nook 🦝';
      case 'kkSlider':
        return 'K.K. Slider 🎸';
      case 'celeste':
        return 'Celeste ⭐';
      case 'blathers':
        return 'Blathers 🦉';
      case 'timmyTommy':
        return 'Timmy & Tommy 🦝';
      case 'spring':
        return 'Spring 🌸';
      case 'summer':
        return 'Summer 🏖️';
      case 'autumn':
        return 'Autumn 🍂';
      case 'winter':
        return 'Winter ❄️';
      case 'pastel':
        return 'Pastel 🎨';
      case 'vibrant':
        return 'Vibrant 💥';
      case 'highContrast':
        return 'High Contrast ⚫⚪';
      default:
        return name;
    }
  }
}
