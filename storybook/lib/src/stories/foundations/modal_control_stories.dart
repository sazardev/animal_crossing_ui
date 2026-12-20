import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

WidgetbookComponent buildModalButtonStories() {
  return WidgetbookComponent(
    name: 'ACUIModalButton',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Confirm',
          );
          final primary = context.knobs.boolean(
            label: 'Primary',
            initialValue: true,
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(
            child: _ModalButtonPlayground(
              label: label,
              primary: primary,
              enabled: enabled,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: StoryWrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ACUIModalButton(
                  label: 'Primary',
                  primary: true,
                  onPressed: () {},
                ),
                ACUIModalButton(label: 'Secondary', onPressed: () {}),
                ACUIModalButton(
                  label: 'Tinted',
                  color: ACUIIslandColor.appTeal.solid,
                  onPressed: () {},
                ),
                ACUIModalButton(
                  label: 'Disabled primary',
                  primary: true,
                  onPressed: null,
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _ModalButtonPlayground extends StatefulWidget {
  const _ModalButtonPlayground({
    required this.label,
    required this.primary,
    required this.enabled,
  });

  final String label;
  final bool primary;
  final bool enabled;

  @override
  State<_ModalButtonPlayground> createState() => _ModalButtonPlaygroundState();
}

class _ModalButtonPlaygroundState extends State<_ModalButtonPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIModalButton(
          label: widget.label.isEmpty ? 'Confirm' : widget.label,
          primary: widget.primary,
          onPressed: widget.enabled ? () => setState(() => _taps++) : null,
        ),
        const SizedBox(height: 16),
        StoryCaption('Taps: $_taps'),
      ],
    );
  }
}

WidgetbookComponent buildDialogCloseButtonStories() {
  return WidgetbookComponent(
    name: 'ACUIDialogCloseButton',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return const StoryCanvas(
            child: Center(child: _DialogClosePlayground()),
          );
        },
      ),
    ],
  );
}

class _DialogClosePlayground extends StatefulWidget {
  const _DialogClosePlayground();

  @override
  State<_DialogClosePlayground> createState() => _DialogClosePlaygroundState();
}

class _DialogClosePlaygroundState extends State<_DialogClosePlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: theme.contentColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
            border: Border.all(color: theme.borderLightColor, width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Dialog header',
                style: ACUITextStyles.titleMedium.copyWith(
                  color: theme.bodyTextColor,
                ),
              ),
              const SizedBox(width: 16),
              ACUIDialogCloseButton(onTap: () => setState(() => _taps++)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        StoryCaption('Close button taps: $_taps'),
      ],
    );
  }
}

WidgetbookComponent buildVerticalDividerStories() {
  return WidgetbookComponent(
    name: 'ACUIVerticalDivider',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final theme = ACUITheme.of(context);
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
            initialValue: 12,
            min: 0,
            max: 32,
            divisions: 8,
            precision: 0,
          );
          final endIndent = context.knobs.double.slider(
            label: 'End indent',
            initialValue: 12,
            min: 0,
            max: 32,
            divisions: 8,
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
                SizedBox(
                  height: 120,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          'Journal',
                          style: ACUITextStyles.titleMedium.copyWith(
                            color: theme.bodyTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      ACUIVerticalDivider(
                        thickness: thickness,
                        indent: indent,
                        endIndent: endIndent,
                        color: customColor
                            ? ACUIIslandColor.appTeal.solid
                            : null,
                      ),
                      const SizedBox(width: 20),
                      Center(
                        child: Text(
                          'Island map',
                          style: ACUITextStyles.titleMedium.copyWith(
                            color: theme.bodyTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  '${thickness.round()} px · indent ${indent.round()} · '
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
            child: SizedBox(
              height: 100,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(child: StoryCaption('Default')),
                  const SizedBox(width: 16),
                  const ACUIVerticalDivider(),
                  const SizedBox(width: 16),
                  Center(child: StoryCaption('Thick')),
                  const SizedBox(width: 16),
                  ACUIVerticalDivider(thickness: 4, color: theme.primaryColor),
                  const SizedBox(width: 16),
                  Center(child: StoryCaption('Tinted')),
                  const SizedBox(width: 16),
                  ACUIVerticalDivider(
                    thickness: 2,
                    indent: 20,
                    endIndent: 20,
                    color: theme.successColor,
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

WidgetbookComponent buildDrawerHeaderStories() {
  return WidgetbookComponent(
    name: 'ACUIDrawerHeader',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island Guide',
          );
          final subtitle = context.knobs.string(
            label: 'Subtitle',
            initialValue: 'Navigation drawer',
          );
          final custom = context.knobs.boolean(
            label: 'Custom decoration',
            initialValue: false,
          );
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            child: SizedBox(
              width: 280,
              child: ACUIDrawerHeader(
                decoration: custom
                    ? BoxDecoration(
                        color: theme.primaryBackgroundColor,
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.lg,
                        ),
                        border: Border.all(color: theme.primaryColor, width: 2),
                      )
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title.isEmpty ? 'Drawer' : title,
                      style: ACUITextStyles.titleLarge.copyWith(
                        color: theme.bodyTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (subtitle.isNotEmpty) StoryCaption(subtitle),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildNavigationDrawerItemStories() {
  return WidgetbookComponent(
    name: 'ACUINavigationDrawerItem',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Home',
          );
          final selected = context.knobs.boolean(
            label: 'Selected',
            initialValue: true,
          );
          final showIcon = context.knobs.boolean(
            label: 'Show icon',
            initialValue: true,
          );
          return StoryCanvas(
            child: _NavDrawerItemPlayground(
              label: label,
              selected: selected,
              showIcon: showIcon,
            ),
          );
        },
      ),
    ],
  );
}

class _NavDrawerItemPlayground extends StatefulWidget {
  const _NavDrawerItemPlayground({
    required this.label,
    required this.selected,
    required this.showIcon,
  });

  final String label;
  final bool selected;
  final bool showIcon;

  @override
  State<_NavDrawerItemPlayground> createState() =>
      _NavDrawerItemPlaygroundState();
}

class _NavDrawerItemPlaygroundState extends State<_NavDrawerItemPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 280,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.contentColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
            border: Border.all(color: theme.borderLightColor, width: 2),
          ),
          child: ACUINavigationDrawerItem(
            label: widget.label.isEmpty ? 'Item' : widget.label,
            selected: widget.selected,
            icon: widget.showIcon
                ? ACUIIcon(
                    StoryIcons.home,
                    size: 18,
                    color: theme.bodyTextColor,
                  )
                : null,
            onTap: () => setState(() => _taps++),
          ),
        ),
        const SizedBox(height: 16),
        StoryCaption('Taps: $_taps'),
      ],
    );
  }
}
