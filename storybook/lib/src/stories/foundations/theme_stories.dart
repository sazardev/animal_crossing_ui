import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_addons.dart';
import '../../storybook_canvas.dart';
import '../../storybook_labels.dart';

WidgetbookComponent buildAppStories() {
  final presets = buildThemePresetMap();
  final presetNames = presets.keys.toList();

  return WidgetbookComponent(
    name: 'ACUIApp',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island Guide',
          );
          final presetName = context.knobs.object.dropdown<String>(
            label: 'Theme preset',
            options: presetNames,
            initialOption: 'Island',
          );
          final dark = context.knobs.boolean(
            label: 'Dark platform brightness',
            initialValue: false,
          );
          final preset = presets[presetName]!;

          return StoryCanvas(
            maxWidth: 900,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 420,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
                      border: Border.all(
                        color: ACUITheme.of(context).borderColor,
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
                      child: MediaQuery(
                        data: MediaQuery.of(context).copyWith(
                          platformBrightness: dark
                              ? Brightness.dark
                              : Brightness.light,
                        ),
                        child: ACUIApp(
                          title: title.isEmpty ? 'ACUI App' : title,
                          theme: preset(dark: false),
                          darkTheme: preset(dark: true),
                          home: Builder(
                            builder: (appContext) {
                              final theme = ACUITheme.of(appContext);
                              return ColoredBox(
                                color: theme.backgroundColor,
                                child: Center(
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.all(
                                      ACUISpacing.lg,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ACUITitle(
                                          title.isEmpty ? 'ACUI App' : title,
                                          size: ACUITitleSize.large,
                                        ),
                                        const SizedBox(height: 16),
                                        ACUICard(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                '$presetName · '
                                                '${dark ? 'dark' : 'light'} '
                                                'platform brightness',
                                                textAlign: TextAlign.center,
                                                style: ACUITextStyles.bodyMedium
                                                    .copyWith(
                                                      color:
                                                          theme.bodyTextColor,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                              ),
                                              const SizedBox(height: 16),
                                              Wrap(
                                                spacing: 12,
                                                runSpacing: 12,
                                                alignment: WrapAlignment.center,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.center,
                                                children: [
                                                  ACUIButton(
                                                    onPressed: () {},
                                                    child: const Text(
                                                      'Explore',
                                                    ),
                                                  ),
                                                  ACUIButton(
                                                    variant: ACUIButtonVariant
                                                        .secondary,
                                                    onPressed: () {},
                                                    child: const Text('Guide'),
                                                  ),
                                                  ACUITag(
                                                    label: const Text('Demo'),
                                                    islandColor:
                                                        ACUIIslandColor.appTeal,
                                                  ),
                                                  const ACUIBadge(
                                                    label: '3',
                                                    standalone: true,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const StoryCaption(
                  'Each ACUIApp configures ACUITheme, a Nunito DefaultTextStyle '
                  'and a fade + slide WidgetsApp route transition.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildThemeStories() {
  final presets = buildThemePresetMap();
  final presetNames = presets.keys.toList();

  return WidgetbookComponent(
    name: 'ACUIThemePresets',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final presetName = context.knobs.object.dropdown<String>(
            label: 'Preset',
            options: presetNames,
            initialOption: 'Island',
          );
          final dark = context.knobs.boolean(
            label: 'Dark',
            initialValue: false,
          );
          final data = presets[presetName]!(dark: dark);
          return StoryCanvas(
            maxWidth: 900,
            child: ACUITheme(
              data: data,
              child: Builder(
                builder: (innerContext) {
                  final theme = ACUITheme.of(innerContext);
                  return Container(
                    padding: const EdgeInsets.all(ACUISpacing.lg),
                    decoration: BoxDecoration(
                      color: theme.backgroundColor,
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
                      border: Border.all(color: theme.borderColor, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$presetName · ${dark ? 'Dark' : 'Light'}',
                          style: ACUITextStyles.headlineMedium.copyWith(
                            color: theme.bodyTextColor,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _Swatch('Primary', theme.primaryColor),
                            _Swatch('Secondary', theme.secondaryColor),
                            _Swatch('Background', theme.backgroundColor),
                            _Swatch('Surface', theme.contentColor),
                            _Swatch('Success', theme.successColor),
                            _Swatch('Warning', theme.warningColor),
                            _Swatch('Error', theme.errorColor),
                            _Swatch('Info', theme.infoColor),
                            _Swatch('Text', theme.bodyTextColor),
                            _Swatch('Muted', theme.textMutedColor),
                            _Swatch('Border', theme.borderColor),
                            _Swatch('Focus', theme.focusColor),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            ACUIButton(
                              onPressed: () {},
                              child: const Text('Primary action'),
                            ),
                            ACUIButton(
                              variant: ACUIButtonVariant.secondary,
                              onPressed: () {},
                              child: const Text('Secondary'),
                            ),
                            ACUIButton(
                              variant: ACUIButtonVariant.dashed,
                              onPressed: () {},
                              child: const Text('Dashed'),
                            ),
                            ACUITag(
                              label: const Text('Island'),
                              islandColor: ACUIIslandColor.appTeal,
                            ),
                            const ACUITag(
                              label: Text('Solid'),
                              variant: ACUITagVariant.solid,
                            ),
                            const ACUIBadge(label: '9', standalone: true),
                            ACUIStarRating(rating: 4, onRatingChanged: (_) {}),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 360),
                          child: const ACUITextField(
                            placeholder: 'Themed text field',
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            maxWidth: 1000,
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                for (final entry in presets.entries)
                  _PresetTile(name: entry.key, data: entry.value(dark: false)),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Palette',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            maxWidth: 1000,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'ISLAND COLORS',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final tone in ACUIIslandColor.values)
                        _IslandSwatch(tone: tone),
                    ],
                  ),
                ),
                StorySection(
                  label: 'SEMANTIC TOKENS · ACTIVE THEME',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _Swatch('Primary', theme.primaryColor),
                      _Swatch('Secondary', theme.secondaryColor),
                      _Swatch('Success', theme.successColor),
                      _Swatch('Warning', theme.warningColor),
                      _Swatch('Error', theme.errorColor),
                      _Swatch('Info', theme.infoColor),
                      _Swatch('Focus', theme.focusColor),
                      _Swatch('Content', theme.contentColor),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final foreground = acuiForegroundOn(
      color,
      light: ACUIReferenceColors.white,
    );
    return Container(
      width: 124,
      height: 64,
      padding: const EdgeInsets.all(10),
      alignment: Alignment.bottomLeft,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        border: Border.all(
          color: ACUITheme.of(context).borderColor,
          width: 1.5,
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: ACUITextStyles.labelMedium.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _IslandSwatch extends StatelessWidget {
  const _IslandSwatch({required this.tone});

  final ACUIIslandColor tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 70,
      padding: const EdgeInsets.all(10),
      alignment: Alignment.bottomLeft,
      decoration: BoxDecoration(
        color: tone.solid,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        border: Border.all(color: tone.solid),
      ),
      child: Text(
        islandColorLabel(tone),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: ACUITextStyles.labelMedium.copyWith(
          color: tone.onSolid,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({required this.name, required this.data});

  final String name;
  final ACUIThemeData data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 210,
      child: ACUITheme(
        data: data,
        child: Builder(
          builder: (innerContext) {
            final theme = ACUITheme.of(innerContext);
            return Container(
              padding: const EdgeInsets.all(ACUISpacing.md),
              decoration: BoxDecoration(
                color: theme.backgroundColor,
                borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
                border: Border.all(color: theme.borderColor, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.bodyTextColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _Dot(color: theme.primaryColor),
                      _Dot(color: theme.secondaryColor),
                      _Dot(color: theme.successColor),
                      _Dot(color: theme.warningColor),
                      _Dot(color: theme.errorColor),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: theme.contentColor,
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                      border: Border.all(color: theme.borderLightColor),
                    ),
                    child: Text(
                      'Content on ${theme.isDark ? 'dark' : 'light'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ACUITextStyles.bodySmall.copyWith(
                        color: theme.bodyTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      margin: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: ACUITheme.of(context).borderLightColor,
          width: 1,
        ),
      ),
    );
  }
}
