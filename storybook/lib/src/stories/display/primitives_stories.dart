import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildBadgeStories() {
  return WidgetbookComponent(
    name: 'ACUIBadge',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(
                  label: 'ANCHORED',
                  child: StoryWrap(
                    spacing: 36,
                    runSpacing: 28,
                    children: [
                      ACUIBadge(
                        label: '3',
                        child: ACUIContainer(width: 44, height: 44),
                      ),
                      ACUIBadge(
                        label: '99+',
                        child: ACUIContainer(width: 44, height: 44),
                      ),
                      ACUIBadge(
                        label: '12',
                        size: ACUIBadgeSize.small,
                        child: ACUIContainer(width: 44, height: 44),
                      ),
                      ACUIBadge(
                        isDot: true,
                        child: ACUIContainer(width: 44, height: 44),
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'STANDALONE & COLORS',
                  child: StoryWrap(
                    children: [
                      ACUIBadge(label: 'NEW', standalone: true),
                      ACUIBadge(
                        label: '5',
                        standalone: true,
                        islandColor: ACUIIslandColor.appGreen,
                      ),
                      ACUIBadge(
                        label: '8',
                        standalone: true,
                        islandColor: ACUIIslandColor.appPink,
                      ),
                      ACUIBadge(
                        label: '1',
                        standalone: true,
                        islandColor: ACUIIslandColor.purple,
                      ),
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

WidgetbookComponent buildAvatarStories() {
  return WidgetbookComponent(
    name: 'ACUIAvatar',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(
                  label: 'SHAPES',
                  child: StoryWrap(
                    spacing: 20,
                    children: [
                      ACUIAvatar(
                        child: Text('A'),
                        semanticLabel: 'Avatar for Avery',
                      ),
                      ACUIAvatar(
                        child: Text('T'),
                        shape: ACUIAvatarShape.square,
                      ),
                      ACUIAvatar(
                        radius: 28,
                        child: Text('M'),
                        backgroundColor: Color(0xFFFFF8E0),
                        foregroundColor: Color(0xFF794F27),
                      ),
                      ACUIAvatar(
                        radius: 36,
                        shape: ACUIAvatarShape.square,
                        child: Text('KK'),
                      ),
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

WidgetbookComponent buildDividerStories() {
  return WidgetbookComponent(
    name: 'ACUIDivider',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(label: 'DASHED BROWN', child: ACUIDivider()),
                StorySection(
                  label: 'THIN',
                  child: ACUIDivider(style: ACUIDividerStyle.thin),
                ),
                StorySection(
                  label: 'HAIRLINE',
                  child: ACUIDivider(style: ACUIDividerStyle.hairline),
                ),
                StorySection(
                  label: 'WAVE YELLOW',
                  child: ACUIDivider(style: ACUIDividerStyle.waveYellow),
                ),
                StorySection(
                  label: 'SQUIGGLE',
                  child: ACUIDivider(style: ACUIDividerStyle.squiggle),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildContainerStories() {
  return WidgetbookComponent(
    name: 'ACUIContainer',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            child: StoryWrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ACUIContainer(
                  padding: const EdgeInsets.all(16),
                  child: const Text('Default container'),
                ),
                ACUIContainer(
                  width: 180,
                  height: 100,
                  alignment: Alignment.center,
                  color: theme.primaryBackgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  child: const Text('Tinted 20px radius'),
                ),
                ACUIContainer(
                  padding: const EdgeInsets.all(20),
                  color: theme.contentColor,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
                  child: const Text('Card-like surface'),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildSectionStories() {
  return WidgetbookComponent(
    name: 'ACUISection',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: ACUISection(
              title: 'Island Stats',
              description: 'A section wrapper with a description and action.',
              action: ACUIButton(
                size: ACUIButtonSize.small,
                onPressed: () {},
                child: const Text('Action'),
              ),
              content: const ACUICard(
                child: Text('Section content goes here.'),
              ),
            ),
          );
        },
      ),
    ],
  );
}
