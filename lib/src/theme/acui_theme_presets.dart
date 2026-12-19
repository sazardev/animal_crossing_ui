import 'package:flutter/widgets.dart';

import 'acui_theme_data.dart';

part 'presets/character_presets.dart';
part 'presets/custom_preset.dart';
part 'presets/island_preset.dart';
part 'presets/seasonal_presets.dart';
part 'presets/utility_presets.dart';

/// Predefined theme presets inspired by Animal Crossing characters and
/// aesthetics. Provides character, seasonal and utility palettes plus a
/// dynamic theme builder.
class ACUIThemePresets {
  ACUIThemePresets._();

  /// The official animal-island-ui palette: cream parchment, mint-teal
  /// primary, warm brown typography and yellow focus rings.
  static ACUIThemeData island({bool dark = false}) => _presetIsland(dark: dark);

  // --- Characters -----------------------------------------------------------

  /// Isabelle: cheerful yellow and warm tones.
  static ACUIThemeData isabelle({bool dark = false}) =>
      _presetIsabelle(dark: dark);

  /// Tom Nook: professional green and brown tones.
  static ACUIThemeData tomNook({bool dark = false}) =>
      _presetTomNook(dark: dark);

  /// K.K. Slider: musical blue and white tones.
  static ACUIThemeData kkSlider({bool dark = false}) =>
      _presetKkSlider(dark: dark);

  /// Celeste: starry pink and purple tones.
  static ACUIThemeData celeste({bool dark = false}) =>
      _presetCeleste(dark: dark);

  /// Blathers: scholarly brown and teal tones.
  static ACUIThemeData blathers({bool dark = false}) =>
      _presetBlathers(dark: dark);

  /// Timmy & Tommy: energetic orange and blue tones.
  static ACUIThemeData timmyTommy({bool dark = false}) =>
      _presetTimmyTommy(dark: dark);

  // --- Seasons --------------------------------------------------------------

  /// Spring: cherry blossom and fresh green tones.
  static ACUIThemeData spring({bool dark = false}) => _presetSpring(dark: dark);

  /// Summer: tropical blue and sunny yellow tones.
  static ACUIThemeData summer({bool dark = false}) => _presetSummer(dark: dark);

  /// Autumn: warm orange and brown tones.
  static ACUIThemeData autumn({bool dark = false}) => _presetAutumn(dark: dark);

  /// Winter: cool blue and white tones.
  static ACUIThemeData winter({bool dark = false}) => _presetWinter(dark: dark);

  // --- Utility --------------------------------------------------------------

  /// Monochromatic palette derived from a single [baseColor].
  static ACUIThemeData monochromatic({
    required Color baseColor,
    bool dark = false,
  }) => _presetMonochromatic(baseColor: baseColor, dark: dark);

  /// High contrast for maximum readability.
  static ACUIThemeData highContrast({bool dark = false}) =>
      _presetHighContrast(dark: dark);

  /// Soft pastel colors.
  static ACUIThemeData pastel({bool dark = false}) => _presetPastel(dark: dark);

  /// Bold, energetic colors.
  static ACUIThemeData vibrant({bool dark = false}) =>
      _presetVibrant(dark: dark);

  // --- Custom builder -------------------------------------------------------

  /// Create a custom theme with full control over all colors.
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
    return _presetCustom(
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      backgroundColor: backgroundColor,
      surfaceColor: surfaceColor,
      textColor: textColor,
      textSecondaryColor: textSecondaryColor,
      borderColor: borderColor,
      disabledColor: disabledColor,
      errorColor: errorColor,
      successColor: successColor,
      warningColor: warningColor,
      infoColor: infoColor,
      dark: dark,
    );
  }

  // --- Catalog --------------------------------------------------------------

  /// All available character themes.
  static const List<String> characterThemes = [
    'island',
    'isabelle',
    'tomNook',
    'kkSlider',
    'celeste',
    'blathers',
    'timmyTommy',
  ];

  /// All available seasonal themes.
  static const List<String> seasonalThemes = [
    'spring',
    'summer',
    'autumn',
    'winter',
  ];

  /// All available utility themes.
  static const List<String> utilityThemes = [
    'pastel',
    'vibrant',
    'highContrast',
  ];

  /// Resolve a theme preset by [name] (defaults to the island theme).
  static ACUIThemeData getTheme(String name, {bool dark = false}) {
    switch (name) {
      case 'island':
        return island(dark: dark);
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
      case 'spring':
        return spring(dark: dark);
      case 'summer':
        return summer(dark: dark);
      case 'autumn':
        return autumn(dark: dark);
      case 'winter':
        return winter(dark: dark);
      case 'pastel':
        return pastel(dark: dark);
      case 'vibrant':
        return vibrant(dark: dark);
      case 'highContrast':
        return highContrast(dark: dark);
      default:
        return dark ? ACUIThemeData.dark() : ACUIThemeData.light();
    }
  }

  /// Human readable label for a theme preset name.
  static String getThemeDisplayName(String name) {
    const names = <String, String>{
      'island': 'Island 🏝️',
      'isabelle': 'Isabelle 🐶',
      'tomNook': 'Tom Nook 🦝',
      'kkSlider': 'K.K. Slider 🎸',
      'celeste': 'Celeste ⭐',
      'blathers': 'Blathers 🦉',
      'timmyTommy': 'Timmy & Tommy 🦝',
      'spring': 'Spring 🌸',
      'summer': 'Summer 🏖️',
      'autumn': 'Autumn 🍂',
      'winter': 'Winter ❄️',
      'pastel': 'Pastel 🎨',
      'vibrant': 'Vibrant 💥',
      'highContrast': 'High Contrast ⚫⚪',
    };
    return names[name] ?? name;
  }
}
