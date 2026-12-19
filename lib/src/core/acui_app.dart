import 'package:flutter/widgets.dart';

import '../theme/acui_theme_data.dart';
import '../theme/acui_text_styles.dart';

/// Root application widget: applies the ACUI theme and a default Nunito text
/// style, and configures a fade/zoom page transition.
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
      child: DefaultTextStyle(
        style: ACUITextStyles.bodyMedium.copyWith(
          color: effectiveTheme.bodyTextColor,
        ),
        child: WidgetsApp(
          title: title,
          color: effectiveTheme.primaryColor,
          debugShowCheckedModeBanner: false,
          home: home,
          pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
            return PageRouteBuilder<T>(
              settings: settings,
              pageBuilder: (context, animation, secondaryAnimation) {
                return builder(context);
              },
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                    final curved = CurvedAnimation(
                      parent: animation,
                      curve: const Cubic(0.4, 0, 0.2, 1),
                    );
                    return FadeTransition(
                      opacity: curved,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.02),
                          end: Offset.zero,
                        ).animate(curved),
                        child: child,
                      ),
                    );
                  },
            );
          },
        ),
      ),
    );
  }
}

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
