import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

WidgetbookComponent buildHoverBuilderStories() {
  return WidgetbookComponent(
    name: 'ACUIHoverBuilder',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: _HoverPlayground(enabled: enabled),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final label in const [
                  'Card hover',
                  'Row hover',
                  'Tag hover',
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ACUIHoverBuilder(
                      builder: (context, hovered) {
                        return AnimatedContainer(
                          duration: ACUIAnimations.fast,
                          curve: ACUIAnimations.standard,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: hovered
                                ? theme.primaryBackgroundColor
                                : theme.contentColor,
                            borderRadius: BorderRadius.circular(
                              ACUIBorderRadius.md,
                            ),
                            border: Border.all(
                              color: hovered
                                  ? theme.primaryColor
                                  : theme.borderLightColor,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(child: Text(label)),
                              Text(
                                hovered ? 'hovered' : 'idle',
                                style: ACUITextStyles.bodySmall.copyWith(
                                  color: theme.textMutedColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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

class _HoverPlayground extends StatefulWidget {
  const _HoverPlayground({required this.enabled});

  final bool enabled;

  @override
  State<_HoverPlayground> createState() => _HoverPlaygroundState();
}

class _HoverPlaygroundState extends State<_HoverPlayground> {
  bool _hovered = false;
  int _changes = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIHoverBuilder(
          enabled: widget.enabled,
          onHoverChanged: (hovered) {
            setState(() {
              _hovered = hovered;
              _changes++;
            });
          },
          builder: (context, hovered) {
            return AnimatedContainer(
              duration: ACUIAnimations.fast,
              curve: ACUIAnimations.standard,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: hovered
                    ? theme.primaryBackgroundColor
                    : theme.contentColor,
                borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
                border: Border.all(
                  color: hovered ? theme.primaryColor : theme.borderLightColor,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    hovered ? 'Hovered' : 'Idle',
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.textColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Move the pointer over this surface',
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textMutedColor,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        StoryCaption(
          widget.enabled
              ? 'Hovered: $_hovered · transitions: $_changes'
              : 'Disabled: pointer tracking is off',
        ),
      ],
    );
  }
}

WidgetbookComponent buildIconStories() {
  return WidgetbookComponent(
    name: 'ACUIIcon',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final iconName = context.knobs.object.dropdown<String>(
            label: 'Glyph',
            options: StoryIcons.named.keys.toList(),
            initialOption: 'Star',
          );
          final size = context.knobs.double.slider(
            label: 'Size',
            initialValue: 40,
            min: 16,
            max: 72,
            divisions: 14,
            precision: 0,
          );
          final tone = context.knobs.object.dropdown<String>(
            label: 'Color',
            options: const [
              'Primary',
              'Body',
              'Success',
              'Warning',
              'Error',
              'Muted',
            ],
            initialOption: 'Primary',
          );
          final color = switch (tone) {
            'Body' => theme.bodyTextColor,
            'Success' => theme.successColor,
            'Warning' => theme.warningColor,
            'Error' => theme.errorColor,
            'Muted' => theme.textMutedColor,
            _ => theme.primaryColor,
          };
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIIcon(StoryIcons.named[iconName]!, size: size, color: color),
                const SizedBox(height: 16),
                StoryCaption('$iconName · ${size.round()} px · $tone'),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            child: Wrap(
              spacing: 24,
              runSpacing: 20,
              children: [
                for (final entry in StoryIcons.named.entries)
                  SizedBox(
                    width: 84,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ACUIIcon(
                          entry.value,
                          size: 28,
                          color: theme.bodyTextColor,
                        ),
                        const SizedBox(height: 8),
                        StoryCaption(entry.key),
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

WidgetbookComponent buildBlobClipperStories() {
  return WidgetbookComponent(
    name: 'ACUIBlobClipper',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Organic modal',
          );
          final width = context.knobs.double.slider(
            label: 'Width',
            initialValue: 280,
            min: 180,
            max: 320,
            divisions: 7,
            precision: 0,
          );
          final height = context.knobs.double.slider(
            label: 'Height',
            initialValue: 150,
            min: 100,
            max: 220,
            divisions: 6,
            precision: 0,
          );
          return StoryCanvas(
            child: Center(
              child: SizedBox(
                width: width,
                height: height,
                child: ClipPath(
                  clipper: ACUIBlobClipper(),
                  child: ColoredBox(
                    color: theme.contentColor,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          label.isEmpty ? 'Blob clip' : label,
                          textAlign: TextAlign.center,
                          style: ACUITextStyles.titleMedium.copyWith(
                            color: theme.bodyTextColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 220,
                      height: 140,
                      child: ClipPath(
                        clipper: ACUIBlobClipper(),
                        child: ColoredBox(
                          color: theme.contentColor,
                          child: Center(
                            child: Text(
                              'Game silhouette',
                              style: ACUITextStyles.bodyMedium.copyWith(
                                color: theme.bodyTextColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const StoryCaption('ACUIBlobClipper'),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 220,
                      height: 140,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: theme.contentColor,
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.modal,
                        ),
                        border: Border.all(color: theme.borderLightColor),
                      ),
                      child: Text(
                        'Rounded surface',
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.bodyTextColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const StoryCaption('Standard modal radius'),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildModalSurfaceStories() {
  return WidgetbookComponent(
    name: 'ACUIModalSurface',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final gameShape = context.knobs.boolean(
            label: 'Game shape',
            initialValue: true,
          );
          final maxWidth = context.knobs.double.slider(
            label: 'Max width',
            initialValue: 360,
            min: 240,
            max: 480,
            divisions: 8,
            precision: 0,
          );
          return StoryCanvas(
            child: Center(
              child: ACUIModalSurface(
                gameShape: gameShape,
                backgroundColor: theme.contentColor,
                padding: const EdgeInsets.fromLTRB(40, 34, 40, 28),
                maxWidth: maxWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Modal surface',
                      style: ACUITextStyles.headlineSmall.copyWith(
                        color: theme.bodyTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Shared background, padding, shadow and clip behavior '
                      'for dialogs and alerts.',
                      textAlign: TextAlign.center,
                      style: ACUITextStyles.bodyMedium.copyWith(
                        color: theme.textMutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          Widget sample(bool gameShape) {
            return ACUIModalSurface(
              gameShape: gameShape,
              backgroundColor: theme.contentColor,
              padding: const EdgeInsets.fromLTRB(34, 28, 34, 24),
              maxWidth: 300,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    gameShape ? 'Game blob' : 'Rounded',
                    style: ACUITextStyles.titleMedium.copyWith(
                      color: theme.bodyTextColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  StoryCaption(
                    gameShape ? 'ACUIBlobClipper' : 'ACUIBorderRadius.modal',
                  ),
                ],
              ),
            );
          }

          return StoryCanvas(
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: [sample(true), sample(false)],
            ),
          );
        },
      ),
    ],
  );
}
