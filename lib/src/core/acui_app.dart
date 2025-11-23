import 'package:flutter/widgets.dart';
import '../theme/acui_theme_data.dart';

/// Your app's entry point - like booting up your Switch to start a new day.
///
/// ACUIApp is the root widget that sets up your entire application with Animal
/// Crossing UI theming. It replaces MaterialApp or CupertinoApp but provides
/// only what you need for the flat, playful ACUI aesthetic.
///
/// ## What it does
///
/// Wraps your app in a WidgetsApp with ACUI theming infrastructure. Automatically
/// handles light/dark mode switching based on system preferences. Provides theme
/// data to all descendant widgets via ACUITheme.of(context).
///
/// ## Contract
///
/// **Required:**
/// - `home`: The initial screen widget (your app's starting point)
///
/// **Optional:**
/// - `theme`: Light theme configuration (default: ACUIThemeData.light())
/// - `darkTheme`: Dark theme configuration (default: ACUIThemeData.dark())
/// - `title`: App title for platform integration (default: empty string)
///
/// **Behavior:**
/// - Automatically switches between light and dark themes based on system settings
/// - Provides theme data to all descendants via ACUITheme InheritedWidget
/// - Uses fade transitions for default page routes
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// void main() {
///   runApp(
///     ACUIApp(
///       title: 'My Island App',
///       home: HomePage(),
///     ),
///   );
/// }
/// ```
///
/// ## Key options
///
/// **Custom theme colors:**
/// ```dart
/// ACUIApp(
///   title: 'My App',
///   theme: ACUIThemeData.light().copyWith(
///     primaryColor: Color(0xFF8BC34A), // Custom green
///     accentColor: Color(0xFFFFC107),  // Custom yellow
///   ),
///   home: HomePage(),
/// )
/// ```
///
/// **Separate light and dark themes:**
/// ```dart
/// ACUIApp(
///   title: 'My App',
///   theme: ACUIThemeData.light().copyWith(
///     primaryColor: ACUIColors.skyBlue,
///   ),
///   darkTheme: ACUIThemeData.dark().copyWith(
///     primaryColor: ACUIColors.deepBlue,
///   ),
///   home: HomePage(),
/// )
/// ```
///
/// **Default themes (no customization):**
/// ```dart
/// ACUIApp(
///   title: 'Simple App',
///   home: HomePage(),
///   // Uses ACUIThemeData.light() and ACUIThemeData.dark() automatically
/// )
/// ```
///
/// ## Developer tips
///
/// **Accessing theme in widgets:** Use ACUITheme.of(context) anywhere in your
/// widget tree to get the current theme:
/// ```dart
/// @override
/// Widget build(BuildContext context) {
///   final theme = ACUITheme.of(context);
///
///   return Container(
///     color: theme.primaryColor,
///     child: Text('Hello', style: TextStyle(color: theme.textColor)),
///   );
/// }
/// ```
///
/// **Safe theme access:** Use ACUITheme.maybeOf(context) if you're not sure
/// ACUIApp is an ancestor (returns null if not found):
/// ```dart
/// final theme = ACUITheme.maybeOf(context);
/// if (theme != null) {
///   // Use theme
/// }
/// ```
///
/// **Navigation:** Use Navigator as usual with ACUIApp:
/// ```dart
/// // Push new route
/// Navigator.push(
///   context,
///   PageRouteBuilder(
///     pageBuilder: (_, __, ___) => DetailScreen(),
///     transitionsBuilder: (_, animation, __, child) {
///       return FadeTransition(opacity: animation, child: child);
///     },
///   ),
/// );
///
/// // Or use ACUIPageTransitions for fancy animations
/// Navigator.push(
///   context,
///   ACUIPageTransitions.bounceTransition(DetailScreen()),
/// );
/// ```
///
/// **Testing theme switching:** Force theme mode for testing:
/// ```dart
/// // In tests or demos
/// ACUITheme(
///   data: ACUIThemeData.dark(), // Force dark mode
///   child: YourWidget(),
/// )
/// ```
///
/// **Performance:** ACUIApp is a thin wrapper around WidgetsApp - minimal
/// overhead. Theme switching rebuilds only affected widgets using theme values.
///
/// ## Common patterns
///
/// **Complete app structure:**
/// ```dart
/// void main() {
///   runApp(MyApp());
/// }
///
/// class MyApp extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return ACUIApp(
///       title: 'Island Manager',
///       theme: ACUIThemeData.light(),
///       home: HomePage(),
///     );
///   }
/// }
///
/// class HomePage extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return ACUIScaffold(
///       type: ACUIScaffoldType.withDrawer,
///       appBar: ACUIAppBar(
///         title: Text('Home'),
///       ),
///       body: Center(
///         child: Text('Welcome to your island!'),
///       ),
///     );
///   }
/// }
/// ```
///
/// **Theme-aware custom widget:**
/// ```dart
/// class MyCustomWidget extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     final theme = ACUITheme.of(context);
///
///     return Container(
///       decoration: BoxDecoration(
///         color: theme.surfaceColor,
///         border: Border.all(color: theme.primaryColor),
///       ),
///       child: Text(
///         'Custom widget',
///         style: TextStyle(color: theme.textColor),
///       ),
///     );
///   }
/// }
/// ```
///
/// **Accessing theme in stateless places:**
/// ```dart
/// // In initState or other lifecycle methods, use context
/// @override
/// void initState() {
///   super.initState();
///   // Can't use ACUITheme.of(context) here directly
///   // Access in build() or didChangeDependencies() instead
/// }
///
/// @override
/// void didChangeDependencies() {
///   super.didChangeDependencies();
///   final theme = ACUITheme.of(context); // Safe here
///   _updateWithTheme(theme);
/// }
/// ```
///
/// ## Composition
///
/// Works with all ACUI widgets. Every ACUI component uses ACUITheme.of(context)
/// internally for consistent theming:
/// - `ACUIScaffold`: Provides complete screen layouts
/// - `ACUIButton`: Respects theme colors automatically
/// - `ACUICard`: Uses theme surface and text colors
/// - All other ACUI components integrate seamlessly
///
/// ## Platform notes
///
/// - **All platforms:** Uses WidgetsApp (no Material or Cupertino dependencies)
/// - **System theme:** Automatically detects light/dark mode from OS
/// - **Color space:** Uses standard RGB colors (no wide gamut)
/// - **Accessibility:** Inherits platform accessibility settings
///
/// ## Advanced: Manual theme control
///
/// If you need to control theme mode explicitly instead of using system settings:
/// ```dart
/// class MyApp extends StatefulWidget {
///   @override
///   State<MyApp> createState() => _MyAppState();
/// }
///
/// class _MyAppState extends State<MyApp> {
///   bool _isDarkMode = false;
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUITheme(
///       data: _isDarkMode ? ACUIThemeData.dark() : ACUIThemeData.light(),
///       child: WidgetsApp(
///         title: 'My App',
///         color: ACUIColors.skyBlue,
///         home: HomePage(
///           onToggleTheme: () => setState(() => _isDarkMode = !_isDarkMode),
///         ),
///         pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
///           return PageRouteBuilder<T>(
///             settings: settings,
///             pageBuilder: (context, animation, secondaryAnimation) {
///               return builder(context);
///             },
///           );
///         },
///       ),
///     );
///   }
/// }
/// ```
///
/// See also: ACUIThemeData for theme configuration, ACUIScaffold for screen layouts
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

/// Inherited widget that makes theme data available throughout the widget tree.
///
/// You rarely need to use ACUITheme directly - ACUIApp sets it up for you.
/// Use ACUITheme.of(context) in your widgets to access the current theme.
///
/// ## What it does
///
/// Provides ACUIThemeData to all descendant widgets via the InheritedWidget
/// mechanism. Automatically notifies widgets when theme changes.
///
/// ## Usage
///
/// **In most cases, use ACUIApp** which wraps this for you:
/// ```dart
/// ACUIApp(
///   theme: ACUIThemeData.light(),
///   home: HomePage(),
/// )
/// ```
///
/// **Direct usage** (for custom setups):
/// ```dart
/// ACUITheme(
///   data: ACUIThemeData.light(),
///   child: YourWidget(),
/// )
/// ```
///
/// **Accessing theme** in any descendant widget:
/// ```dart
/// final theme = ACUITheme.of(context);
/// // Use theme.primaryColor, theme.textColor, etc.
/// ```
///
/// **Safe access** (returns null if no ACUITheme ancestor):
/// ```dart
/// final theme = ACUITheme.maybeOf(context);
/// if (theme != null) {
///   // Use theme
/// }
/// ```
///
/// See also: ACUIApp for app-level setup, ACUIThemeData for theme configuration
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
