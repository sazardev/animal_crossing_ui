part of '../acui_theme_presets.dart';

ACUIThemeData _presetIsland({bool dark = false}) {
  return dark ? ACUIThemeData.dark() : ACUIThemeData.light();
}
