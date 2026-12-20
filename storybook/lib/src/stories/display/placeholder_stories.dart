import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

WidgetbookComponent buildSkeletonStories() {
  return WidgetbookComponent(
    name: 'ACUISkeleton',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final circle = context.knobs.boolean(
            label: 'Circle',
            initialValue: false,
          );
          final width = context.knobs.double.slider(
            label: 'Width',
            initialValue: 240,
            min: 80,
            max: 320,
            divisions: 12,
            precision: 0,
          );
          final height = context.knobs.double.slider(
            label: 'Height',
            initialValue: 24,
            min: 12,
            max: 120,
            divisions: 9,
            precision: 0,
          );
          final radius = context.knobs.double.slider(
            label: 'Corner radius',
            initialValue: 12,
            min: 0,
            max: 32,
            divisions: 8,
            precision: 0,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUISkeleton(
                  width: circle ? height : width,
                  height: height,
                  borderRadius: radius,
                  circle: circle,
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  circle
                      ? 'Circle · ${height.round()} px'
                      : '${width.round()} × ${height.round()} px · '
                            'radius ${radius.round()}',
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'CARD PLACEHOLDER',
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: const ACUICard(
                      child: Row(
                        children: [
                          ACUISkeleton(width: 48, height: 48, circle: true),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ACUISkeleton(width: 180, height: 16),
                                SizedBox(height: 10),
                                ACUISkeletonText(lines: 2),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const StorySection(
                  label: 'BLOCK SIZES',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ACUISkeleton(width: 120, height: 18),
                      ACUISkeleton(width: 180, height: 24, borderRadius: 8),
                      ACUISkeleton(width: 64, height: 64, circle: true),
                      ACUISkeleton(width: 120, height: 64, borderRadius: 20),
                    ],
                  ),
                ),
                StorySection(
                  label: 'LINES',
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: const ACUISkeletonText(lines: 4),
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

WidgetbookComponent buildSkeletonTextStories() {
  return WidgetbookComponent(
    name: 'ACUISkeletonText',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final lines = context.knobs.int.slider(
            label: 'Lines',
            initialValue: 3,
            min: 1,
            max: 6,
          );
          final lineHeight = context.knobs.double.slider(
            label: 'Line height',
            initialValue: 12,
            min: 8,
            max: 24,
            divisions: 8,
            precision: 0,
          );
          final spacing = context.knobs.double.slider(
            label: 'Spacing',
            initialValue: 10,
            min: 4,
            max: 20,
            divisions: 8,
            precision: 0,
          );
          final lastLineWidthFactor = context.knobs.double.slider(
            label: 'Last line width',
            initialValue: 0.6,
            min: 0.3,
            max: 1.0,
            divisions: 7,
            precision: 1,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ACUISkeletonText(
                    lines: lines,
                    lineHeight: lineHeight,
                    spacing: spacing,
                    lastLineWidthFactor: lastLineWidthFactor,
                  ),
                  const SizedBox(height: 16),
                  StoryCaption(
                    '$lines lines · ${lineHeight.round()} px height · '
                    'last ${(lastLineWidthFactor * 100).round()}%',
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final lines in const [1, 3, 6])
                  StorySection(
                    label: '$lines LINE${lines == 1 ? '' : 'S'}',
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: ACUISkeletonText(lines: lines),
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

WidgetbookComponent buildEmptyStateStories() {
  return WidgetbookComponent(
    name: 'ACUIEmptyState',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'No fossils yet',
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue:
                'Donate your first fossil to Blathers to start the '
                'museum collection.',
          );
          final size = context.knobs.object.dropdown<ACUIEmptyStateSize>(
            label: 'Size',
            options: ACUIEmptyStateSize.values,
            initialOption: ACUIEmptyStateSize.medium,
          );
          final bordered = context.knobs.boolean(
            label: 'Bordered',
            initialValue: false,
          );
          final showIcon = context.knobs.boolean(
            label: 'Show icon',
            initialValue: true,
          );
          final showAction = context.knobs.boolean(
            label: 'Action button',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ACUIEmptyState(
                title: title.isEmpty ? null : title,
                message: message.isEmpty ? 'Nothing here yet.' : message,
                size: size,
                bordered: bordered,
                icon: showIcon
                    ? const ACUIIcon(StoryIcons.search, size: 56)
                    : null,
                action: showAction ? () {} : null,
                actionLabel: showAction ? 'Donate fossil' : null,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const StorySection(
                  label: 'SMALL',
                  child: ACUIEmptyState(
                    size: ACUIEmptyStateSize.small,
                    title: 'No mail',
                    message: 'Your mailbox is empty today.',
                  ),
                ),
                const StorySection(
                  label: 'MEDIUM · BORDERED',
                  child: ACUIEmptyState(
                    title: 'No fossils yet',
                    message: 'Donate a fossil to start the collection.',
                    bordered: true,
                    icon: ACUIIcon(StoryIcons.search, size: 56),
                  ),
                ),
                const StorySection(
                  label: 'LARGE · WITH ACTION',
                  child: ACUIEmptyState(
                    size: ACUIEmptyStateSize.large,
                    title: 'The museum is waiting',
                    message:
                        'Catch bugs, fish and fossils to fill the galleries.',
                    action: _noopEmptyAction,
                    actionLabel: 'Start collecting',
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

void _noopEmptyAction() {}
