import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

/// Wraps every use case with the ACUI application shell so previews use the
/// framework-free [WidgetsApp] base provided by the library.
Widget acuiPreviewAppBuilder(BuildContext context, Widget child) {
  return ACUIApp(home: child);
}

/// Every built-in light/dark theme preset in display order.
Map<String, ACUIThemeData Function({bool dark})> buildThemePresetMap() {
  return {
    'Island': ({bool dark = false}) => ACUIThemePresets.island(dark: dark),
    'Isabelle': ({bool dark = false}) => ACUIThemePresets.isabelle(dark: dark),
    'Tom Nook': ({bool dark = false}) => ACUIThemePresets.tomNook(dark: dark),
    'K.K. Slider': ({bool dark = false}) =>
        ACUIThemePresets.kkSlider(dark: dark),
    'Celeste': ({bool dark = false}) => ACUIThemePresets.celeste(dark: dark),
    'Blathers': ({bool dark = false}) => ACUIThemePresets.blathers(dark: dark),
    'Timmy & Tommy': ({bool dark = false}) =>
        ACUIThemePresets.timmyTommy(dark: dark),
    'Spring': ({bool dark = false}) => ACUIThemePresets.spring(dark: dark),
    'Summer': ({bool dark = false}) => ACUIThemePresets.summer(dark: dark),
    'Autumn': ({bool dark = false}) => ACUIThemePresets.autumn(dark: dark),
    'Winter': ({bool dark = false}) => ACUIThemePresets.winter(dark: dark),
    'Pastel': ({bool dark = false}) => ACUIThemePresets.pastel(dark: dark),
    'Vibrant': ({bool dark = false}) => ACUIThemePresets.vibrant(dark: dark),
    'High contrast': ({bool dark = false}) =>
        ACUIThemePresets.highContrast(dark: dark),
    'Monochromatic': ({bool dark = false}) => ACUIThemePresets.monochromatic(
      baseColor: const Color(0xFFE5B584),
      dark: dark,
    ),
  };
}

/// Global addons available in the storybook workbench.
List<WidgetbookAddon> buildStorybookAddons() {
  final presetBuilders = buildThemePresetMap();

  final themes = <WidgetbookTheme<ACUIThemeData>>[
    for (final entry in presetBuilders.entries) ...[
      WidgetbookTheme(
        name: '${entry.key} · Light',
        data: entry.value(dark: false),
      ),
      WidgetbookTheme(
        name: '${entry.key} · Dark',
        data: entry.value(dark: true),
      ),
    ],
  ];

  return [
    ViewportAddon(Viewports.all),
    ThemeAddon<ACUIThemeData>(
      themes: themes,
      initialTheme: themes.first,
      themeBuilder: (context, theme, child) {
        return ACUITheme(
          data: theme,
          child: DefaultTextStyle(
            style: ACUITextStyles.bodyMedium.copyWith(
              color: theme.bodyTextColor,
            ),
            child: child,
          ),
        );
      },
    ),
    TextScaleAddon(),
    ZoomAddon(),
    InspectorAddon(),
  ];
}
