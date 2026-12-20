import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

WidgetbookComponent buildButtonStories() {
  return WidgetbookComponent(
    name: 'ACUIButton',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Catch a fish',
          );
          final variant = context.knobs.object.dropdown<ACUIButtonVariant>(
            label: 'Variant',
            options: ACUIButtonVariant.values,
            initialOption: ACUIButtonVariant.primary,
            labelBuilder: (variant) => switch (variant) {
              ACUIButtonVariant.primary => 'Primary',
              ACUIButtonVariant.secondary => 'Secondary',
              ACUIButtonVariant.dashed => 'Dashed',
              ACUIButtonVariant.text => 'Text',
              ACUIButtonVariant.link => 'Link',
            },
          );
          final size = context.knobs.object.dropdown<ACUIButtonSize>(
            label: 'Size',
            options: ACUIButtonSize.values,
            initialOption: ACUIButtonSize.medium,
            labelBuilder: (size) => switch (size) {
              ACUIButtonSize.small => 'Small',
              ACUIButtonSize.medium => 'Medium',
              ACUIButtonSize.large => 'Large',
            },
          );
          final danger = context.knobs.boolean(
            label: 'Danger',
            initialValue: false,
          );
          final ghost = context.knobs.boolean(
            label: 'Ghost',
            initialValue: false,
          );
          final loading = context.knobs.boolean(
            label: 'Loading',
            initialValue: false,
          );
          final disabled = context.knobs.boolean(
            label: 'Disabled',
            initialValue: false,
          );
          final fullWidth = context.knobs.boolean(
            label: 'Full width',
            initialValue: false,
          );
          final showIcon = context.knobs.boolean(
            label: 'Leading icon',
            initialValue: false,
          );

          return StoryCanvas(
            child: _ButtonPlayground(
              label: label,
              variant: variant,
              size: size,
              danger: danger,
              ghost: ghost,
              loading: loading,
              disabled: disabled,
              fullWidth: fullWidth,
              showIcon: showIcon,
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
                  label: 'VARIANTS',
                  child: StoryWrap(
                    children: [
                      ACUIButton(
                        onPressed: () {},
                        child: const Text('Primary'),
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
                      ACUIButton(
                        variant: ACUIButtonVariant.text,
                        onPressed: () {},
                        child: const Text('Text'),
                      ),
                      ACUIButton(
                        variant: ACUIButtonVariant.link,
                        onPressed: () {},
                        child: const Text('Link'),
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'SIZES',
                  child: StoryWrap(
                    children: [
                      ACUIButton(
                        size: ACUIButtonSize.small,
                        onPressed: () {},
                        child: const Text('Small'),
                      ),
                      ACUIButton(onPressed: () {}, child: const Text('Medium')),
                      ACUIButton(
                        size: ACUIButtonSize.large,
                        onPressed: () {},
                        child: const Text('Large'),
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'STATES',
                  child: StoryWrap(
                    children: [
                      ACUIButton(
                        danger: true,
                        onPressed: () {},
                        child: const Text('Delete island'),
                      ),
                      ACUIButton(
                        ghost: true,
                        onPressed: () {},
                        child: const Text('Ghost'),
                      ),
                      ACUIButton(
                        loading: true,
                        onPressed: () {},
                        child: const Text('Saving...'),
                      ),
                      ACUIButton(
                        disabled: true,
                        onPressed: () {},
                        child: const Text('Disabled'),
                      ),
                      ACUIButton(
                        onPressed: null,
                        child: const Text('No callback'),
                      ),
                      ACUIButton(
                        onPressed: () {},
                        icon: const ACUIIcon(StoryIcons.add, size: 18),
                        child: const Text('With icon'),
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'FULL WIDTH',
                  child: SizedBox(
                    width: 320,
                    child: ACUIButton(
                      fullWidth: true,
                      onPressed: () {},
                      child: const Text('Fly to another island'),
                    ),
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

class _ButtonPlayground extends StatefulWidget {
  const _ButtonPlayground({
    required this.label,
    required this.variant,
    required this.size,
    required this.danger,
    required this.ghost,
    required this.loading,
    required this.disabled,
    required this.fullWidth,
    required this.showIcon,
  });

  final String label;
  final ACUIButtonVariant variant;
  final ACUIButtonSize size;
  final bool danger;
  final bool ghost;
  final bool loading;
  final bool disabled;
  final bool fullWidth;
  final bool showIcon;

  @override
  State<_ButtonPlayground> createState() => _ButtonPlaygroundState();
}

class _ButtonPlaygroundState extends State<_ButtonPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: ACUIButton(
            variant: widget.variant,
            size: widget.size,
            danger: widget.danger,
            ghost: widget.ghost,
            loading: widget.loading,
            disabled: widget.disabled,
            fullWidth: widget.fullWidth,
            icon: widget.showIcon
                ? const ACUIIcon(StoryIcons.add, size: 18)
                : null,
            onPressed: widget.disabled ? null : () => setState(() => _taps++),
            child: Text(widget.label.isEmpty ? 'Untitled' : widget.label),
          ),
        ),
        const SizedBox(height: 16),
        StoryCaption('Taps: $_taps'),
      ],
    );
  }
}
