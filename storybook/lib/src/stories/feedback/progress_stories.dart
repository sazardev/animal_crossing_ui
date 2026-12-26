import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildLinearProgressStories() {
  return WidgetbookComponent(
    name: 'ACUILinearProgress',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final indeterminate = context.knobs.boolean(
            label: 'Indeterminate',
            initialValue: false,
          );
          final value = context.knobs.double.slider(
            label: 'Value',
            initialValue: 0.65,
            min: 0,
            max: 1,
            divisions: 20,
            precision: 2,
          );
          final tone = context.knobs.object.dropdown<ACUIProgressTone>(
            label: 'Tone',
            options: ACUIProgressTone.values,
            initialOption: ACUIProgressTone.teal,
          );
          final size = context.knobs.object.dropdown<ACUIProgressSize>(
            label: 'Size',
            options: ACUIProgressSize.values,
            initialOption: ACUIProgressSize.middle,
          );
          final showLabel = context.knobs.boolean(
            label: 'Show percentage',
            initialValue: true,
          );
          final labelPosition = context.knobs.object
              .dropdown<ACUIProgressLabelPosition>(
                label: 'Label position',
                options: ACUIProgressLabelPosition.values,
                initialOption: ACUIProgressLabelPosition.right,
              );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ACUILinearProgress(
                    value: indeterminate ? null : value,
                    tone: tone,
                    size: size,
                    showLabel: showLabel,
                    labelPosition: labelPosition,
                    semanticLabel: 'Island completion',
                  ),
                  const SizedBox(height: 16),
                  StoryCaption(
                    indeterminate
                        ? 'Indeterminate loading animation'
                        : 'Value: ${(value * 100).round()}% · ${tone.name} · '
                              '${size.name}',
                  ),
                ],
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  StorySection(
                    label: 'TONES',
                    child: Column(
                      children: [
                        ACUILinearProgress(value: 0.8),
                        const SizedBox(height: 12),
                        ACUILinearProgress(
                          value: 0.7,
                          tone: ACUIProgressTone.yellow,
                        ),
                        const SizedBox(height: 12),
                        ACUILinearProgress(
                          value: 0.6,
                          tone: ACUIProgressTone.green,
                        ),
                        const SizedBox(height: 12),
                        ACUILinearProgress(
                          value: 0.5,
                          tone: ACUIProgressTone.brown,
                        ),
                        const SizedBox(height: 12),
                        ACUILinearProgress(
                          value: 0.4,
                          tone: ACUIProgressTone.pink,
                        ),
                      ],
                    ),
                  ),
                  StorySection(
                    label: 'SIZES & LABEL',
                    child: Column(
                      children: [
                        ACUILinearProgress(
                          value: 0.35,
                          size: ACUIProgressSize.small,
                          showLabel: true,
                        ),
                        const SizedBox(height: 12),
                        ACUILinearProgress(
                          value: 0.65,
                          showLabel: true,
                          labelPosition: ACUIProgressLabelPosition.left,
                        ),
                        const SizedBox(height: 12),
                        ACUILinearProgress(
                          value: 0.9,
                          size: ACUIProgressSize.large,
                        ),
                        const SizedBox(height: 12),
                        const ACUILinearProgress(value: 1),
                      ],
                    ),
                  ),
                  StorySection(
                    label: 'INDETERMINATE & EDGE VALUES',
                    child: Column(
                      children: [
                        const ACUILinearProgress(value: null, showLabel: true),
                        const SizedBox(height: 12),
                        const ACUILinearProgress(value: 0, showLabel: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildProgressIndicatorStories() {
  return WidgetbookComponent(
    name: 'ACUIProgressIndicator',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final indeterminate = context.knobs.boolean(
            label: 'Indeterminate',
            initialValue: false,
          );
          final value = context.knobs.double.slider(
            label: 'Value',
            initialValue: 0.72,
            min: 0,
            max: 1,
            divisions: 20,
            precision: 2,
          );
          final size = context.knobs.double.slider(
            label: 'Size',
            initialValue: 56,
            min: 24,
            max: 96,
            divisions: 12,
            precision: 0,
          );
          final strokeWidth = context.knobs.double.slider(
            label: 'Stroke width',
            initialValue: 6,
            min: 2,
            max: 12,
            divisions: 10,
            precision: 0,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIProgressIndicator(
                  value: indeterminate ? null : value,
                  size: size,
                  strokeWidth: strokeWidth,
                  semanticLabel: 'Upload progress',
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  indeterminate
                      ? 'Indeterminate spinner'
                      : 'Value: ${(value * 100).round()}% · '
                            '${size.round()} px',
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: StoryWrap(
              spacing: 28,
              runSpacing: 28,
              children: [
                ACUIProgressIndicator(value: 0.25, size: 44),
                ACUIProgressIndicator(value: 0.5, size: 44),
                ACUIProgressIndicator(value: 0.75, size: 44),
                ACUIProgressIndicator(value: 1, size: 44),
                ACUIProgressIndicator(value: 0, size: 44),
                ACUIProgressIndicator(value: null, size: 44),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildLoadingSpinnerStories() {
  return WidgetbookComponent(
    name: 'ACUILoadingSpinner',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final style = context.knobs.object.dropdown<ACUILoadingStyle>(
            label: 'Style',
            options: ACUILoadingStyle.values,
            initialOption: ACUILoadingStyle.spinner,
          );
          final size = context.knobs.double.slider(
            label: 'Size',
            initialValue: 48,
            min: 24,
            max: 96,
            divisions: 12,
            precision: 0,
          );
          final strokeWidth = context.knobs.double.slider(
            label: 'Stroke width',
            initialValue: 4,
            min: 2,
            max: 8,
            divisions: 6,
            precision: 0,
          );
          final text = context.knobs.string(
            label: 'Text',
            initialValue: 'Loading island...',
          );
          final tint = context.knobs.object.dropdown<String>(
            label: 'Color',
            options: const ['Theme', 'Primary', 'Success', 'Warning', 'Error'],
            initialOption: 'Theme',
          );
          final color = switch (tint) {
            'Primary' => theme.primaryColor,
            'Success' => theme.successColor,
            'Warning' => theme.warningColor,
            'Error' => theme.errorColor,
            _ => null,
          };
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUILoadingSpinner(
                  style: style,
                  size: size,
                  strokeWidth: strokeWidth,
                  text: text.isEmpty ? null : text,
                  color: color,
                ),
                const SizedBox(height: 16),
                StoryCaption('${style.name} · ${size.round()} px · $tint'),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: StoryWrap(
              spacing: 32,
              runSpacing: 32,
              children: [
                for (final style in ACUILoadingStyle.values)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ACUILoadingSpinner(style: style),
                      const SizedBox(height: 12),
                      StoryCaption(style.name),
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
