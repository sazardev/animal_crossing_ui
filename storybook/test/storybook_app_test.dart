import 'package:acui_storybook/src/storybook_addons.dart';
import 'package:acui_storybook/src/storybook_app.dart';
import 'package:acui_storybook/src/storybook_canvas.dart';
import 'package:acui_storybook/src/storybook_directories.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';

const _catalogComponents = <String>[
  'ACUIButton',
  'ACUITextField',
  'ACUISearchBar',
  'ACUIDropdown',
  'ACUISwitch',
  'ACUICheckbox',
  'ACUIRadio',
  'ACUIRadioListTile',
  'ACUISlider',
  'ACUIStarRating',
  'ACUICard',
  'ACUITitle',
  'ACUITag',
  'ACUIChip',
  'ACUIBadge',
  'ACUIAvatar',
  'ACUIDivider',
  'ACUIVerticalDivider',
  'ACUIContainer',
  'ACUISection',
  'ACUIListView',
  'ACUIListViewBuilder',
  'ACUIGridView',
  'ACUIGridViewBuilder',
  'ACUIListTile',
  'ACUIExpansionPanel',
  'ACUITable',
  'ACUIDataTable',
  'ACUISkeleton',
  'ACUISkeletonText',
  'ACUIEmptyState',
  'ACUIBanner',
  'ACUIAlert',
  'ACUIDialog',
  'ACUIDialogBox',
  'ACUISnackbar',
  'ACUIToast',
  'ACUITooltip',
  'ACUILinearProgress',
  'ACUIProgressIndicator',
  'ACUILoadingSpinner',
  'ACUITabBar',
  'ACUITabView',
  'ACUIAppBar',
  'ACUIBottomNavigationBar',
  'ACUIDrawer',
  'ACUIDrawerHeader',
  'ACUINavigationDrawer',
  'ACUINavigationDrawerItem',
  'ACUIMenu',
  'ACUIScaffold',
  'ACUIDatePicker',
  'ACUITimePicker',
  'ACUIBellCounter',
  'ACUIWeatherWidget',
  'ACUISeasonalBanner',
  'ACUIVillagerCard',
  'ACUIFossilDisplay',
  'ACUIFruitCounter',
  'ACUICatalogCard',
  'ACUIMessageBottle',
  'ACUINookPhone',
  'ACUIProgressTracker',
  'ACUIAchievementBadge',
  'ACUIInventoryGrid',
  'ACUIReactionWheel',
  'ACUIHoverBuilder',
  'ACUIIcon',
  'ACUIModalSurface',
  'ACUIModalButton',
  'ACUIBlobClipper',
  'ACUIDialogCloseButton',
  'ACUIApp',
  'ACUIThemePresets',
];

void main() {
  testWidgets('renders the catalog navigation and home', (tester) async {
    await _configureViewport(tester, const Size(1440, 900));

    await tester.pumpWidget(const StorybookApp());
    await tester.pumpAndSettle();

    expect(find.text('ACUI Storybook'), findsOneWidget);
    expect(find.text('Actions & Inputs'), findsOneWidget);

    final directories = buildStorybookDirectories();
    final categories = directories.whereType<WidgetbookCategory>().toList();
    expect(categories, hasLength(6));

    final root = WidgetbookRoot(children: directories);
    final componentNames = root
        .findAll((node) => node is WidgetbookComponent)
        .whereType<WidgetbookComponent>()
        .map((node) => node.name)
        .toList();
    expect(componentNames.toSet(), containsAll(_catalogComponents));
    expect(componentNames, hasLength(_catalogComponents.length));

    final useCases = root.leaves.whereType<WidgetbookUseCase>().toList();
    expect(
      useCases.length,
      greaterThanOrEqualTo(140),
      reason:
          'Every catalog component should expose playground and state '
          'coverage.',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('every use case renders on desktop without layout exceptions', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _expectAllUseCasesRender(tester);
  }, timeout: const Timeout(Duration(minutes: 4)));

  testWidgets('every use case renders on mobile without layout exceptions', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(390, 844));
    await _expectAllUseCasesRender(tester);
  }, timeout: const Timeout(Duration(minutes: 4)));

  testWidgets('alert modal story confirms and reports the result', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _pumpUseCase(tester, _findUseCase('ACUIAlert', 'Modal'));

    await tester.tap(find.text('Show alert'));
    await tester.pumpAndSettle();
    expect(find.text('Move your house?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Result: cancelled'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dialog modal story opens and returns the selected action', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _pumpUseCase(tester, _findUseCase('ACUIDialog', 'Modal'));

    await tester.tap(find.text('Open dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Island invitation'), findsOneWidget);

    await tester.tap(find.text('Visit'));
    await tester.pumpAndSettle();
    expect(find.text('Result: visited'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('toast story shows and clears controller overlays', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _pumpUseCase(tester, _findUseCase('ACUIToast', 'Playground'));

    expect(find.byType(ACUIToast), findsOneWidget);
    await tester.tap(find.text('Show timed toast'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ACUIToast), findsNWidgets(2));

    await tester.tap(find.text('Clear toasts'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ACUIToast), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('drawer modal story opens overlay and closes on item tap', (
    tester,
  ) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _pumpUseCase(tester, _findUseCase('ACUIDrawer', 'Modal'));

    await tester.tap(find.text('Open drawer'));
    await tester.pumpAndSettle();
    expect(find.text('Island Guide'), findsOneWidget);

    await tester.tap(find.text('Design'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Overlay opens: 1 · closed: 1. '
        'Tap the scrim or an item to close.',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('scaffold story exposes all ten layout types', (tester) async {
    await _configureViewport(tester, const Size(1440, 900));
    await _pumpUseCase(tester, _findUseCase('ACUIScaffold', 'Types'));

    for (final type in ACUIScaffoldType.values) {
      expect(
        find.text(type.name.toUpperCase()),
        findsOneWidget,
        reason: 'Missing scaffold type preview for ${type.name}.',
      );
    }
    expect(tester.takeException(), isNull);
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

WidgetbookUseCase _findUseCase(String component, String useCaseName) {
  final root = WidgetbookRoot(children: buildStorybookDirectories());
  return root.leaves.whereType<WidgetbookUseCase>().firstWhere(
    (useCase) =>
        useCase.name == useCaseName &&
        useCase.path.toLowerCase().contains(component.toLowerCase()),
    orElse: () => throw StateError(
      'No use case "$useCaseName" found for component "$component".',
    ),
  );
}

Future<void> _pumpUseCase(
  WidgetTester tester,
  WidgetbookUseCase useCase,
) async {
  final route = Uri(
    path: '/',
    queryParameters: {'path': useCase.path},
  ).toString();
  await tester.pumpWidget(
    Widgetbook(
      key: ValueKey('interaction:${useCase.path}'),
      directories: buildStorybookDirectories(),
      initialRoute: route,
      addons: buildStorybookAddons(),
      appBuilder: acuiPreviewAppBuilder,
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 120));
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
