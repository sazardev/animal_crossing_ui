# Animal Crossing UI - Theme System Guide

## Overview

Animal Crossing UI v0.3.0 introduces a comprehensive theming system with **16+ predefined themes** and powerful customization tools. Every theme supports both light and dark modes.

## Quick Reference

### Character Themes 🎮

| Theme | Description | Use Case |
|-------|-------------|----------|
| **Isabelle 🐶** | Cheerful yellow & coral | Friendly, welcoming interfaces |
| **Tom Nook 🦝** | Professional green & brown | Business, trustworthy apps |
| **K.K. Slider 🎸** | Musical blue & white | Creative, artistic apps |
| **Celeste ⭐** | Starry pink & purple | Dreamy, whimsical interfaces |
| **Blathers 🦉** | Scholarly brown & teal | Educational, knowledge apps |
| **Timmy & Tommy 🦝** | Energetic orange & blue | Retail, shopping interfaces |

### Seasonal Themes 🌸

| Theme | Description | Best For |
|-------|-------------|----------|
| **Spring 🌸** | Cherry blossom & fresh green | March-May seasonal updates |
| **Summer 🏖️** | Tropical blue & sunny yellow | June-August beach vibes |
| **Autumn 🍂** | Warm orange & brown | September-November cozy feel |
| **Winter ❄️** | Cool blue & white | December-February snow theme |

### Utility Themes 🎨

| Theme | Description | Purpose |
|-------|-------------|---------|
| **Pastel 🎨** | Soft, gentle colors | Calming, gentle interfaces |
| **Vibrant 💥** | Bold, energetic colors | High-energy, exciting apps |
| **High Contrast ⚫⚪** | Maximum readability | Accessibility needs |

## Usage Examples

### Static Preset Usage

```dart
// Simplest - use predefined theme
ACUIApp(
  theme: ACUIThemePresets.isabelle(),
  darkTheme: ACUIThemePresets.isabelle(dark: true),
  home: const HomePage(),
)
```

### Dynamic Theme Switching

```dart
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _currentTheme = 'isabelle';

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      theme: ACUIThemePresets.getTheme(_currentTheme),
      darkTheme: ACUIThemePresets.getTheme(_currentTheme, dark: true),
      home: ThemePickerPage(
        currentTheme: _currentTheme,
        onThemeChanged: (theme) => setState(() => _currentTheme = theme),
      ),
    );
  }
}
```

### Theme Picker UI

```dart
// Get all available themes
final characterThemes = ACUIThemePresets.characterThemes;
// ['isabelle', 'tomNook', 'kkSlider', 'celeste', 'blathers', 'timmyTommy']

final seasonalThemes = ACUIThemePresets.seasonalThemes;
// ['spring', 'summer', 'autumn', 'winter']

final utilityThemes = ACUIThemePresets.utilityThemes;
// ['pastel', 'vibrant', 'highContrast']

// Build picker
ListView(
  children: [
    ...characterThemes.map((name) => ListTile(
      title: Text(ACUIThemePresets.getThemeDisplayName(name)),
      onTap: () => onThemeChanged(name),
    )),
  ],
)
```

### Monochromatic Theme

```dart
// Generate entire theme from single color
final greenTheme = ACUIThemePresets.monochromatic(
  baseColor: const Color(0xFF6B8E23),
  dark: false,
);

ACUIApp(
  theme: greenTheme,
  home: const HomePage(),
)
```

### Custom Theme Builder

```dart
// Full control over every color
final customTheme = ACUIThemePresets.custom(
  primaryColor: const Color(0xFFFF6B9D),
  secondaryColor: const Color(0xFFC44569),
  backgroundColor: const Color(0xFFFFFAFC),
  surfaceColor: const Color(0xFFFFF5F7),
  textColor: const Color(0xFF3E2A2E),
  // ... all other colors optional
  dark: false,
);

ACUIApp(
  theme: customTheme,
  home: const HomePage(),
)
```

## Advanced Features

### Programmatic Theme Generation

The `custom()` builder automatically generates harmonious colors:

```dart
// Only provide primary - others generated automatically
final autoTheme = ACUIThemePresets.custom(
  primaryColor: const Color(0xFF6B8E23),
  // Secondary color auto-generated with +30° hue shift
  // Background/surface colors auto-generated from primary
  // Text colors set to defaults
  dark: false,
);
```

### HSL Color Manipulation

The monochromatic builder uses HSL for perfect color harmony:

```dart
final baseColor = Color(0xFF6B8E23);
final hsl = HSLColor.fromColor(baseColor);

// Light theme variations
primaryColor = baseColor
secondaryColor = hsl.withLightness(0.35).toColor()
backgroundColor = hsl.withLightness(0.98).toColor()
surfaceColor = hsl.withLightness(0.95).toColor()
// ... etc
```

## Best Practices

### 1. Theme Consistency
```dart
// ✅ DO: Match light and dark themes
theme: ACUIThemePresets.isabelle(),
darkTheme: ACUIThemePresets.isabelle(dark: true),

// ❌ DON'T: Mix different theme families
theme: ACUIThemePresets.isabelle(),
darkTheme: ACUIThemePresets.tomNook(dark: true), // Jarring transition!
```

### 2. Seasonal Updates
```dart
// Update theme based on current month
String getSeasonalTheme() {
  final month = DateTime.now().month;
  if (month >= 3 && month <= 5) return 'spring';
  if (month >= 6 && month <= 8) return 'summer';
  if (month >= 9 && month <= 11) return 'autumn';
  return 'winter';
}

ACUIApp(
  theme: ACUIThemePresets.getTheme(getSeasonalTheme()),
  ...
)
```

### 3. User Preferences
```dart
// Save user's theme choice
SharedPreferences prefs = await SharedPreferences.getInstance();
await prefs.setString('theme', themeName);

// Load on startup
String savedTheme = prefs.getString('theme') ?? 'isabelle';
```

### 4. Accessibility
```dart
// Provide high contrast option
final useHighContrast = MediaQuery.of(context).highContrast;
final theme = useHighContrast 
    ? ACUIThemePresets.highContrast()
    : ACUIThemePresets.getTheme(userTheme);
```

## Theme Color Structure

Every theme includes these semantic colors:

```dart
class ACUIThemeData {
  final Color primaryColor;        // Main brand color
  final Color secondaryColor;      // Accent color
  final Color backgroundColor;     // App background
  final Color surfaceColor;        // Cards, containers
  final Color textColor;           // Primary text
  final Color textSecondaryColor;  // Secondary text
  final Color borderColor;         // Subtle borders (flat design)
  final Color disabledColor;       // Disabled states
  final Color errorColor;          // Error messages
  final Color successColor;        // Success states
  final Color warningColor;        // Warning messages
  final Color infoColor;           // Info messages
}
```

## Migration from v0.2.0

```dart
// Before (v0.2.0)
ACUIApp(
  theme: ACUIThemeData.light(),
  darkTheme: ACUIThemeData.dark(),
  ...
)

// After (v0.3.0) - Old way still works!
ACUIApp(
  theme: ACUIThemeData.light(),  // ✅ Still supported
  darkTheme: ACUIThemeData.dark(),
  ...
)

// After (v0.3.0) - New way with themes
ACUIApp(
  theme: ACUIThemePresets.isabelle(),
  darkTheme: ACUIThemePresets.isabelle(dark: true),
  ...
)
```

## Tips & Tricks

### Theme Preview Cards

```dart
Widget buildThemePreview(String themeName) {
  final theme = ACUIThemePresets.getTheme(themeName);
  
  return Row(
    children: [
      Container(width: 20, height: 20, color: theme.primaryColor),
      Container(width: 20, height: 20, color: theme.secondaryColor),
      Container(width: 20, height: 20, color: theme.successColor),
      Container(width: 20, height: 20, color: theme.errorColor),
      SizedBox(width: 8),
      Text(ACUIThemePresets.getThemeDisplayName(themeName)),
    ],
  );
}
```

### Gradual Theme Transition

```dart
class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  String _currentTheme = 'isabelle';
  String _targetTheme = 'isabelle';

  void changeTheme(String newTheme) {
    setState(() => _targetTheme = newTheme);
    _controller.forward().then((_) {
      setState(() => _currentTheme = _targetTheme);
      _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: 1.0 - _controller.value,
          child: ACUIApp(
            theme: ACUIThemePresets.getTheme(_currentTheme),
            home: child!,
          ),
        );
      },
      child: HomePage(...),
    );
  }
}
```

### Theme-Based Asset Selection

```dart
String getThemedAsset(String themeName) {
  switch (themeName) {
    case 'isabelle':
      return 'assets/isabelle_bg.png';
    case 'spring':
      return 'assets/cherry_blossom_bg.png';
    default:
      return 'assets/default_bg.png';
  }
}
```

## Future Enhancements

Planned for v0.4.0:
- More character themes (Sable, Brewster, Kicks, etc.)
- Holiday themes (Halloween, Christmas, Easter)
- Regional themes (Japanese, Nordic, Tropical)
- Theme interpolation/morphing
- Theme generation from images
- Community theme repository

## Community Themes

Share your custom themes! Visit our GitHub discussions to:
- Share your custom theme presets
- Request new character themes
- Showcase your themed apps
- Get theming help from the community

---

**Package**: animal_crossing_ui v0.3.0  
**Author**: Animal Crossing UI Contributors  
**License**: MIT  
**Documentation**: https://pub.dev/packages/animal_crossing_ui
