import 'package:flutter/widgets.dart';
import 'animal_crossing_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      title: 'Animal Crossing UI Demo',
      theme: ACUIThemeData.light(),
      darkTheme: ACUIThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return ColoredBox(
      color: theme.backgroundColor,
      child: Column(
        children: [
          ACUIAppBar(
            title: const Text('Animal Crossing UI'),
            backgroundColor: theme.primaryColor,
          ),
          Expanded(
            child: Center(
              child: ACUIButton(
                onPressed: () {},
                child: const Text('Hello, Animal Crossing!'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
