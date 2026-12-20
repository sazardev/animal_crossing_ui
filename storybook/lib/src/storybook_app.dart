import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import 'storybook_addons.dart';
import 'storybook_directories.dart';

/// Root widget of the Animal Crossing UI widget catalog.
class StorybookApp extends StatelessWidget {
  const StorybookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final directories = buildStorybookDirectories();
    final root = WidgetbookRoot(children: directories);
    final componentCount = root
        .findAll((node) => node is WidgetbookComponent)
        .length;
    final useCaseCount = root.leaves.whereType<WidgetbookUseCase>().length;

    return Widgetbook(
      directories: directories,
      appBuilder: acuiPreviewAppBuilder,
      addons: buildStorybookAddons(),
      home: _StorybookHome(
        componentCount: componentCount,
        useCaseCount: useCaseCount,
      ),
      header: const _StorybookHeader(),
      headerPadding: const EdgeInsets.all(16),
    );
  }
}

class _StorybookHeader extends StatelessWidget {
  const _StorybookHeader();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'ACUI Storybook',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 2),
        Text('Animal Crossing UI · Widgetbook', style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _StorybookHome extends StatelessWidget {
  const _StorybookHome({
    required this.componentCount,
    required this.useCaseCount,
  });

  final int componentCount;
  final int useCaseCount;

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      theme: ACUIThemePresets.island(),
      darkTheme: ACUIThemePresets.island(dark: true),
      home: Builder(
        builder: (context) {
          final theme = ACUITheme.of(context);
          return ColoredBox(
            color: theme.backgroundColor,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(ACUISpacing.xl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const ACUITitle(
                        'Animal Crossing UI',
                        size: ACUITitleSize.large,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Cozy, flat Flutter widgets built without Material or '
                        'Cupertino. Pick a story on the left to preview '
                        'components in isolation.',
                        textAlign: TextAlign.center,
                        style: ACUITextStyles.bodyLarge.copyWith(
                          color: theme.bodyTextColor,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ACUICard(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$componentCount components · $useCaseCount '
                              'use cases',
                              style: ACUITextStyles.titleMedium.copyWith(
                                color: theme.textColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tweak props with Knobs, switch ACUI themes and '
                              'viewports from Addons, then inspect layout and '
                              'accessibility.',
                              textAlign: TextAlign.center,
                              style: ACUITextStyles.bodyMedium.copyWith(
                                color: theme.textMutedColor,
                                fontWeight: FontWeight.w500,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
