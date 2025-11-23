import 'package:flutter/widgets.dart';
import '../theme/acui_theme_data.dart';

/// Root application widget for Animal Crossing UI apps.
/// Provides theme data to all descendants without Material or Cupertino dependencies.
class ACUIApp extends StatelessWidget {
  const ACUIApp({
    required this.home,
    this.theme,
    this.darkTheme,
    this.title = '',
    super.key,
  });

  final Widget home;
  final ACUIThemeData? theme;
  final ACUIThemeData? darkTheme;
  final String title;

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final effectiveTheme = brightness == Brightness.dark
        ? (darkTheme ?? ACUIThemeData.dark())
        : (theme ?? ACUIThemeData.light());

    return ACUITheme(
      data: effectiveTheme,
      child: WidgetsApp(
        title: title,
        color: effectiveTheme.primaryColor,
        home: home,
        pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
          return PageRouteBuilder<T>(
            settings: settings,
            pageBuilder: (context, animation, secondaryAnimation) {
              return builder(context);
            },
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          );
        },
      ),
    );
  }
}

/// Inherited widget to provide theme data down the widget tree
class ACUITheme extends InheritedWidget {
  const ACUITheme({required this.data, required super.child, super.key});

  final ACUIThemeData data;

  static ACUIThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<ACUITheme>();
    return theme?.data ?? ACUIThemeData.light();
  }

  static ACUIThemeData? maybeOf(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<ACUITheme>();
    return theme?.data;
  }

  @override
  bool updateShouldNotify(ACUITheme oldWidget) {
    return data != oldWidget.data;
  }
}
