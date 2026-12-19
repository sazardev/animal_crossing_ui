import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Widget wrapApp(
  Widget child, {
  ACUIThemeData? theme,
  Size size = const Size(800, 900),
}) {
  return ACUIApp(
    theme: theme ?? ACUIThemeData.light(),
    darkTheme: ACUIThemeData.dark(),
    home: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(width: size.width, height: size.height, child: child),
    ),
  );
}

BoxDecoration? decorationOf(WidgetTester tester, Finder finder) {
  final widget = tester.widget(finder);
  if (widget is AnimatedContainer) return widget.decoration as BoxDecoration?;
  if (widget is Container) return widget.decoration as BoxDecoration?;
  if (widget is DecoratedBox) return widget.decoration as BoxDecoration?;
  return null;
}
