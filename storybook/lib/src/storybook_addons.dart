import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

/// Wraps every use case with the ACUI application shell so previews use the
/// framework-free [WidgetsApp] base provided by the library.
Widget acuiPreviewAppBuilder(BuildContext context, Widget child) {
  return ACUIApp(home: child);
}

/// Global addons available in the storybook workbench.
List<WidgetbookAddon> buildStorybookAddons() {
  final themes = <WidgetbookTheme<ACUIThemeData>>[
    WidgetbookTheme(name: 'Island · Light', data: ACUIThemePresets.island()),
    WidgetbookTheme(
      name: 'Island · Dark',
      data: ACUIThemePresets.island(dark: true),
    ),
    WidgetbookTheme(name: 'Autumn', data: ACUIThemePresets.autumn()),
    WidgetbookTheme(name: 'Winter', data: ACUIThemePresets.winter()),
    WidgetbookTheme(name: 'Pastel', data: ACUIThemePresets.pastel()),
    WidgetbookTheme(
      name: 'High contrast',
      data: ACUIThemePresets.highContrast(),
    ),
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
