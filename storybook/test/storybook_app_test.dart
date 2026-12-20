import 'package:acui_storybook/src/storybook_addons.dart';
import 'package:acui_storybook/src/storybook_app.dart';
import 'package:acui_storybook/src/storybook_canvas.dart';
import 'package:acui_storybook/src/storybook_directories.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  testWidgets('renders the catalog navigation and home', (tester) async {
    await _configureViewport(tester, const Size(1440, 900));

    await tester.pumpWidget(const StorybookApp());
    await tester.pumpAndSettle();

    expect(find.text('ACUI Storybook'), findsOneWidget);
    expect(find.text('Actions & Inputs'), findsOneWidget);

    final directories = buildStorybookDirectories();
    final categories = directories.whereType<WidgetbookCategory>().toList();
    expect(categories, hasLength(5));

    final root = WidgetbookRoot(children: directories);
    final useCases = root.leaves.whereType<WidgetbookUseCase>().toList();
    expect(useCases.length, greaterThanOrEqualTo(60));
    expect(tester.takeException(), isNull);
  });

  testWidgets('every use case renders on desktop without layout exceptions', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _expectAllUseCasesRender(tester);
  });

  testWidgets('every use case renders on mobile without layout exceptions', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(390, 844));
    await _expectAllUseCasesRender(tester);
  });
}

Future<void> _expectAllUseCasesRender(WidgetTester tester) async {
  final directories = buildStorybookDirectories();
  final root = WidgetbookRoot(children: directories);
  final useCases = root.leaves.whereType<WidgetbookUseCase>().toList();

  for (final useCase in useCases) {
    final route = Uri(
      path: '/',
      queryParameters: {'path': useCase.path},
    ).toString();
    await tester.pumpWidget(
      Widgetbook(
        key: ValueKey('story:${useCase.path}'),
        directories: directories,
        initialRoute: route,
        addons: buildStorybookAddons(),
        appBuilder: acuiPreviewAppBuilder,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));

    expect(
      find.byType(StoryCanvas),
      findsOneWidget,
      reason: 'Use case ${useCase.path} did not render its story canvas.',
    );
    expect(
      tester.takeException(),
      isNull,
      reason: 'Use case ${useCase.path} threw during rendering.',
    );
  }

  await tester.pumpWidget(const SizedBox.shrink());
}

Future<void> _configureViewport(WidgetTester tester, Size size) async {
  await tester.binding.setSurfaceSize(size);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(() async {
    await tester.binding.setSurfaceSize(null);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
