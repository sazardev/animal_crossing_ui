import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';
import '../../storybook_labels.dart';

WidgetbookComponent buildBadgeStories() {
  return WidgetbookComponent(
    name: 'ACUIBadge',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(label: 'Label', initialValue: '3');
          final size = context.knobs.object.dropdown<ACUIBadgeSize>(
            label: 'Size',
            options: ACUIBadgeSize.values,
            initialOption: ACUIBadgeSize.medium,
            labelBuilder: (value) => value.name,
          );
          final tone = context.knobs.object.dropdown<ACUIIslandColor>(
            label: 'Island color',
            options: ACUIIslandColor.values,
            initialOption: ACUIIslandColor.appTeal,
            labelBuilder: islandColorLabel,
          );
          final isDot = context.knobs.boolean(
            label: 'Dot',
            initialValue: false,
          );
          final standalone = context.knobs.boolean(
            label: 'Standalone',
            initialValue: false,
          );
          final showBadge = context.knobs.boolean(
            label: 'Show badge',
            initialValue: true,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIBadge(
                  label: label.isEmpty ? null : label,
                  size: size,
                  islandColor: tone,
                  isDot: isDot,
                  standalone: standalone,
                  showBadge: showBadge,
                  semanticLabel: 'Preview badge',
                  child: standalone
                      ? null
                      : const ACUIContainer(
                          width: 48,
                          height: 48,
                          alignment: Alignment.center,
                          child: ACUIIcon(StoryIcons.notifications, size: 22),
                        ),
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  '${isDot ? 'Dot' : 'Label'} · ${size.name} · '
                  '${islandColorLabel(tone)} · '
                  '${standalone ? 'standalone' : 'anchored'}',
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
              children: [
                StorySection(
                  label: 'ANCHORED',
                  child: StoryWrap(
                    spacing: 36,
                    runSpacing: 28,
                    children: [
                      ACUIBadge(
                        label: '3',
                        child: const ACUIContainer(width: 44, height: 44),
                      ),
                      ACUIBadge(
                        label: '99+',
                        child: const ACUIContainer(width: 44, height: 44),
                      ),
                      ACUIBadge(
                        label: '12',
                        size: ACUIBadgeSize.small,
                        child: const ACUIContainer(width: 44, height: 44),
                      ),
                      const ACUIBadge(
                        isDot: true,
                        child: ACUIContainer(width: 44, height: 44),
                      ),
                      const ACUIBadge(
                        showBadge: false,
                        label: 'Hidden',
                        child: ACUIContainer(width: 44, height: 44),
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'STANDALONE & COLORS',
                  child: StoryWrap(
                    children: [
                      const ACUIBadge(label: 'NEW', standalone: true),
                      const ACUIBadge(
                        label: '5',
                        standalone: true,
                        size: ACUIBadgeSize.small,
                      ),
                      const ACUIBadge(
                        label: '5',
                        standalone: true,
                        islandColor: ACUIIslandColor.appGreen,
                      ),
                      const ACUIBadge(
                        label: '8',
                        standalone: true,
                        islandColor: ACUIIslandColor.appPink,
                      ),
                      const ACUIBadge(
                        label: '1',
                        standalone: true,
                        islandColor: ACUIIslandColor.purple,
                      ),
                      const ACUIBadge(
                        isDot: true,
                        standalone: true,
                        islandColor: ACUIIslandColor.appRed,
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
        name: 'Playground',
        builder: (context) {
          final initials = context.knobs.string(
            label: 'Initials',
            initialValue: 'A',
          );
          final radius = context.knobs.double.slider(
            label: 'Radius',
            initialValue: 28,
            min: 16,
            max: 48,
            divisions: 8,
            precision: 0,
          );
          final shape = context.knobs.object.dropdown<ACUIAvatarShape>(
            label: 'Shape',
            options: ACUIAvatarShape.values,
            initialOption: ACUIAvatarShape.circle,
            labelBuilder: (value) => value.name,
          );
          final tone = context.knobs.object.dropdown<String>(
            label: 'Color',
            options: const ['Default', 'Teal', 'Yellow', 'Pink'],
            initialOption: 'Default',
          );
          final backgroundColor = switch (tone) {
            'Teal' => ACUIIslandColor.appTeal.solid,
            'Yellow' => ACUIIslandColor.appYellow.solid,
            'Pink' => ACUIIslandColor.appPink.solid,
            _ => null,
          };
          final foregroundColor = switch (tone) {
            'Teal' => ACUIIslandColor.appTeal.onSolid,
            'Yellow' => ACUIIslandColor.appYellow.onSolid,
            'Pink' => ACUIIslandColor.appPink.onSolid,
            _ => null,
          };
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIAvatar(
                  radius: radius,
                  shape: shape,
                  backgroundColor: backgroundColor,
                  foregroundColor: foregroundColor,
                  semanticLabel: 'Avatar preview',
                  child: Text(
                    initials.isEmpty ? '?' : initials,
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                  ),
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  '${shape.name} · radius ${radius.round()} · $tone',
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
            child: StorySection(
              label: 'SHAPES & SIZES',
              child: StoryWrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  ACUIAvatar(
                    child: Text('A'),
                    semanticLabel: 'Avatar for Avery',
                  ),
                  ACUIAvatar(child: Text('T'), shape: ACUIAvatarShape.square),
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
                  ACUIAvatar(radius: 16),
                  ACUIAvatar(radius: 44, child: Text('C')),
                ],
              ),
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
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final style = context.knobs.object.dropdown<ACUIDividerStyle>(
            label: 'Style',
            options: ACUIDividerStyle.values,
            initialOption: ACUIDividerStyle.dashedBrown,
          );
          final customThickness = context.knobs.boolean(
            label: 'Custom thickness',
            initialValue: false,
          );
          final thickness = context.knobs.double.slider(
            label: 'Thickness',
            initialValue: 2,
            min: 1,
            max: 6,
            divisions: 5,
            precision: 0,
          );
          final indent = context.knobs.double.slider(
            label: 'Indent',
            initialValue: 16,
            min: 0,
            max: 64,
            divisions: 16,
            precision: 0,
          );
          final endIndent = context.knobs.double.slider(
            label: 'End indent',
            initialValue: 16,
            min: 0,
            max: 64,
            divisions: 16,
            precision: 0,
          );
          final customColor = context.knobs.boolean(
            label: 'Custom color',
            initialValue: false,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIDivider(
                  style: style,
                  thickness: customThickness ? thickness : null,
                  indent: indent,
                  endIndent: endIndent,
                  color: customColor ? theme.primaryColor : null,
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  '${style.name} · indent ${indent.round()} · '
                  'end ${endIndent.round()}',
                ),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final style in ACUIDividerStyle.values)
                  StorySection(
                    label: style.name.toUpperCase(),
                    child: ACUIDivider(style: style),
                  ),
                StorySection(
                  label: 'CUSTOM COLOR, THICKNESS & INDENTS',
                  child: ACUIDivider(
                    style: ACUIDividerStyle.thin,
                    thickness: 3,
                    color: theme.primaryColor,
                    indent: 32,
                    endIndent: 32,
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

WidgetbookComponent buildContainerStories() {
  return WidgetbookComponent(
    name: 'ACUIContainer',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
          final width = context.knobs.double.slider(
            label: 'Width',
            initialValue: 240,
            min: 120,
            max: 320,
            divisions: 10,
            precision: 0,
          );
          final height = context.knobs.double.slider(
            label: 'Height',
            initialValue: 100,
            min: 60,
            max: 180,
            divisions: 8,
            precision: 0,
          );
          final radius = context.knobs.double.slider(
            label: 'Border radius',
            initialValue: 20,
            min: 0,
            max: 32,
            divisions: 8,
            precision: 0,
          );
          final padding = context.knobs.double.slider(
            label: 'Padding',
            initialValue: 16,
            min: 8,
            max: 28,
            divisions: 10,
            precision: 0,
          );
          final tone = context.knobs.object.dropdown<String>(
            label: 'Tone',
            options: const [
              'Default',
              'Primary bg',
              'Content',
              'Teal',
              'Yellow',
            ],
            initialOption: 'Default',
          );
          final alignment = context.knobs.object.dropdown<Alignment>(
            label: 'Alignment',
            options: const [
              Alignment.topLeft,
              Alignment.center,
              Alignment.bottomRight,
            ],
            initialOption: Alignment.center,
            labelBuilder: (value) => value.toString(),
          );
          final color = switch (tone) {
            'Primary bg' => theme.primaryBackgroundColor,
            'Content' => theme.contentColor,
            'Teal' => ACUIIslandColor.appTeal.solid,
            'Yellow' => ACUIIslandColor.appYellow.solid,
            _ => theme.secondaryBackgroundColor,
          };
          final textColor = switch (tone) {
            'Teal' => ACUIIslandColor.appTeal.onSolid,
            'Yellow' => ACUIIslandColor.appYellow.onSolid,
            _ => theme.bodyTextColor,
          };
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIContainer(
                  width: width,
                  height: height,
                  padding: EdgeInsets.all(padding),
                  color: color,
                  borderRadius: BorderRadius.circular(radius),
                  alignment: alignment,
                  child: Text(
                    'Container preview',
                    style: ACUITextStyles.bodyMedium.copyWith(color: textColor),
                  ),
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  '${width.round()} × ${height.round()} · radius '
                  '${radius.round()} · $tone',
                ),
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
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(20),
                  color: theme.contentColor,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
                  child: const Text('Card-like surface'),
                ),
                ACUIContainer(
                  width: 180,
                  height: 100,
                  alignment: Alignment.center,
                  color: ACUIIslandColor.appYellow.solid,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
                  child: const Text('Island yellow'),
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
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island Stats',
          );
          final description = context.knobs.string(
            label: 'Description',
            initialValue: 'A section wrapper with a description and action.',
          );
          final showAction = context.knobs.boolean(
            label: 'Show action',
            initialValue: true,
          );
          return StoryCanvas(
            child: _SectionPlayground(
              title: title,
              description: description,
              showAction: showAction,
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
                ACUISection(
                  title: 'Island Stats',
                  description:
                      'A section wrapper with a description and action.',
                  action: ACUIButton(
                    size: ACUIButtonSize.small,
                    onPressed: () {},
                    child: const Text('Action'),
                  ),
                  content: const ACUICard(
                    child: Text('Section content goes here.'),
                  ),
                ),
                const ACUISection(
                  title: 'Island Stats',
                  content: ACUICard(child: Text('Title and content only.')),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _SectionPlayground extends StatefulWidget {
  const _SectionPlayground({
    required this.title,
    required this.description,
    required this.showAction,
  });

  final String title;
  final String description;
  final bool showAction;

  @override
  State<_SectionPlayground> createState() => _SectionPlaygroundState();
}

class _SectionPlaygroundState extends State<_SectionPlayground> {
  int _actionTaps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUISection(
          title: widget.title.isEmpty ? 'Section' : widget.title,
          description: widget.description.isEmpty ? null : widget.description,
          action: widget.showAction
              ? ACUIButton(
                  size: ACUIButtonSize.small,
                  onPressed: () => setState(() => _actionTaps++),
                  child: const Text('Action'),
                )
              : null,
          content: const ACUICard(child: Text('Section content goes here.')),
        ),
        const SizedBox(height: 8),
        StoryCaption('Action taps: $_actionTaps'),
      ],
    );
  }
}
