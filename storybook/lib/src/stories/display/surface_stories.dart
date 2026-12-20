import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_labels.dart';

WidgetbookComponent buildCardStories() {
  return WidgetbookComponent(
    name: 'ACUICard',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final variant = context.knobs.object.dropdown<ACUICardVariant>(
            label: 'Variant',
            options: ACUICardVariant.values,
            initialOption: ACUICardVariant.standard,
            labelBuilder: (variant) => switch (variant) {
              ACUICardVariant.standard => 'Standard',
              ACUICardVariant.dashed => 'Dashed',
              ACUICardVariant.pattern => 'Pattern',
            },
          );
          final islandColor = context.knobs.objectOrNull
              .dropdown<ACUIIslandColor>(
                label: 'Island color',
                options: const [
                  ACUIIslandColor.appTeal,
                  ACUIIslandColor.appYellow,
                  ACUIIslandColor.appPink,
                  ACUIIslandColor.appBlue,
                  ACUIIslandColor.appGreen,
                ],
                initialOption: null,
                defaultToNull: true,
                labelBuilder: islandColorLabel,
              );
          final hoverable = context.knobs.boolean(
            label: 'Hoverable',
            initialValue: false,
          );
          final interactive = context.knobs.boolean(
            label: 'Tappable',
            initialValue: false,
          );
          return StoryCanvas(
            child: _CardPlayground(
              variant: variant,
              islandColor: islandColor,
              hoverable: hoverable,
              interactive: interactive,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(
                  label: 'VARIANTS',
                  child: StoryWrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      SizedBox(
                        width: 200,
                        child: ACUICard(child: Text('Standard card')),
                      ),
                      SizedBox(
                        width: 200,
                        child: ACUICard(
                          variant: ACUICardVariant.dashed,
                          child: Text('Dashed placeholder'),
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: ACUICard(
                          variant: ACUICardVariant.pattern,
                          child: Text('Pattern card'),
                        ),
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'ISLAND COLORS',
                  child: StoryWrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      SizedBox(
                        width: 200,
                        child: ACUICard(
                          islandColor: ACUIIslandColor.appYellow,
                          child: Text('Yellow'),
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: ACUICard(
                          islandColor: ACUIIslandColor.appTeal,
                          child: Text('Teal'),
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: ACUICard(
                          islandColor: ACUIIslandColor.appPink,
                          child: Text('Pink'),
                        ),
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

class _CardPlayground extends StatefulWidget {
  const _CardPlayground({
    required this.variant,
    required this.islandColor,
    required this.hoverable,
    required this.interactive,
  });

  final ACUICardVariant variant;
  final ACUIIslandColor? islandColor;
  final bool hoverable;
  final bool interactive;

  @override
  State<_CardPlayground> createState() => _CardPlaygroundState();
}

class _CardPlaygroundState extends State<_CardPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: ACUICard(
            variant: widget.variant,
            islandColor: widget.islandColor,
            hoverable: widget.hoverable,
            onTap: widget.interactive ? () => setState(() => _taps++) : null,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Island Workshop',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 6),
                Text('Craft, customize and share your island designs.'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        StoryCaption('Card taps: $_taps'),
      ],
    );
  }
}

WidgetbookComponent buildTitleStories() {
  return WidgetbookComponent(
    name: 'ACUITitle',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island Journal',
          );
          final variant = context.knobs.object.dropdown<ACUITitleVariant>(
            label: 'Variant',
            options: ACUITitleVariant.values,
            initialOption: ACUITitleVariant.ribbon,
            labelBuilder: (variant) => switch (variant) {
              ACUITitleVariant.ribbon => 'Ribbon',
              ACUITitleVariant.layer => 'Layered paper',
              ACUITitleVariant.tab => 'Notepad tab',
            },
          );
          final size = context.knobs.object.dropdown<ACUITitleSize>(
            label: 'Size',
            options: ACUITitleSize.values,
            initialOption: ACUITitleSize.middle,
            labelBuilder: (size) => switch (size) {
              ACUITitleSize.small => 'Small',
              ACUITitleSize.middle => 'Middle',
              ACUITitleSize.large => 'Large',
            },
          );
          return StoryCanvas(
            child: ACUITitle(
              title.isEmpty ? 'Untitled' : title,
              variant: variant,
              size: size,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(
                  label: 'VARIANTS',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ACUITitle('Ribbon title'),
                      SizedBox(height: 18),
                      ACUITitle(
                        'Layered title',
                        variant: ACUITitleVariant.layer,
                      ),
                      SizedBox(height: 18),
                      ACUITitle('Notepad title', variant: ACUITitleVariant.tab),
                    ],
                  ),
                ),
                StorySection(
                  label: 'SIZES',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ACUITitle('Small heading', size: ACUITitleSize.small),
                      SizedBox(height: 14),
                      ACUITitle('Middle heading'),
                      SizedBox(height: 18),
                      ACUITitle('Large heading', size: ACUITitleSize.large),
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

WidgetbookComponent buildTagStories() {
  return WidgetbookComponent(
    name: 'ACUITag',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Fruit',
          );
          final variant = context.knobs.object.dropdown<ACUITagVariant>(
            label: 'Variant',
            options: ACUITagVariant.values,
            initialOption: ACUITagVariant.soft,
          );
          final size = context.knobs.object.dropdown<ACUITagSize>(
            label: 'Size',
            options: ACUITagSize.values,
            initialOption: ACUITagSize.medium,
          );
          final islandColor = context.knobs.object.dropdown<ACUIIslandColor>(
            label: 'Island color',
            options: const [
              ACUIIslandColor.appTeal,
              ACUIIslandColor.appYellow,
              ACUIIslandColor.appPink,
              ACUIIslandColor.appGreen,
              ACUIIslandColor.brown,
            ],
            initialOption: ACUIIslandColor.appTeal,
            labelBuilder: islandColorLabel,
          );
          final closable = context.knobs.boolean(
            label: 'Closable',
            initialValue: false,
          );
          final disabled = context.knobs.boolean(
            label: 'Disabled',
            initialValue: false,
          );
          return StoryCanvas(
            child: ACUITag(
              label: Text(label.isEmpty ? 'Tag' : label),
              variant: variant,
              size: size,
              islandColor: islandColor,
              closable: closable,
              disabled: disabled,
              onClose: closable ? () {} : null,
              onTap: disabled ? null : () {},
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(
                  label: 'VARIANTS',
                  child: StoryWrap(
                    children: [
                      ACUITag(label: Text('Soft')),
                      ACUITag(
                        label: Text('Solid'),
                        variant: ACUITagVariant.solid,
                      ),
                      ACUITag(
                        label: Text('Outlined'),
                        variant: ACUITagVariant.outlined,
                      ),
                      ACUITag(
                        label: Text('Dashed'),
                        variant: ACUITagVariant.dashed,
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'COLORS & SIZES',
                  child: StoryWrap(
                    children: [
                      ACUITag(
                        label: Text('Small'),
                        size: ACUITagSize.small,
                        islandColor: ACUIIslandColor.appGreen,
                      ),
                      ACUITag(
                        label: Text('Medium'),
                        islandColor: ACUIIslandColor.appYellow,
                      ),
                      ACUITag(
                        label: Text('Large'),
                        size: ACUITagSize.large,
                        islandColor: ACUIIslandColor.appPink,
                      ),
                      const ACUITag(label: Text('Closable'), closable: true),
                      const ACUITag(label: Text('Disabled'), disabled: true),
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

WidgetbookComponent buildChipStories() {
  return WidgetbookComponent(
    name: 'ACUIChip',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Apple',
          );
          final variant = context.knobs.object.dropdown<ACUITagVariant>(
            label: 'Variant',
            options: ACUITagVariant.values,
            initialOption: ACUITagVariant.soft,
          );
          final size = context.knobs.object.dropdown<ACUITagSize>(
            label: 'Size',
            options: ACUITagSize.values,
            initialOption: ACUITagSize.medium,
          );
          final deletable = context.knobs.boolean(
            label: 'Deletable',
            initialValue: true,
          );
          final tappable = context.knobs.boolean(
            label: 'Tappable',
            initialValue: true,
          );
          final islandColor = context.knobs.object.dropdown<ACUIIslandColor>(
            label: 'Island color',
            options: const [
              ACUIIslandColor.appTeal,
              ACUIIslandColor.appYellow,
              ACUIIslandColor.appRed,
              ACUIIslandColor.appGreen,
            ],
            initialOption: ACUIIslandColor.appTeal,
            labelBuilder: islandColorLabel,
          );
          return StoryCanvas(
            child: _ChipPlayground(
              label: label,
              variant: variant,
              size: size,
              deletable: deletable,
              tappable: tappable,
              islandColor: islandColor,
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
                      for (final variant in ACUITagVariant.values)
                        ACUIChip(
                          label: Text(variant.name),
                          variant: variant,
                          onDeleted: () {},
                        ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'SIZES & COLORS',
                  child: StoryWrap(
                    children: [
                      const ACUIChip(
                        label: Text('Small'),
                        size: ACUITagSize.small,
                        islandColor: ACUIIslandColor.appGreen,
                      ),
                      const ACUIChip(label: Text('Medium')),
                      const ACUIChip(
                        label: Text('Large'),
                        size: ACUITagSize.large,
                        islandColor: ACUIIslandColor.appYellow,
                      ),
                      const ACUIChip(label: Text('Static'), onTap: _noop),
                      ACUIChip(
                        label: const Text('Custom'),
                        backgroundColor: ACUIIslandColor.appPink.solid,
                        textColor: ACUIIslandColor.appPink.onSolid,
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

void _noop() {}

class _ChipPlayground extends StatefulWidget {
  const _ChipPlayground({
    required this.label,
    required this.variant,
    required this.size,
    required this.deletable,
    required this.tappable,
    required this.islandColor,
  });

  final String label;
  final ACUITagVariant variant;
  final ACUITagSize size;
  final bool deletable;
  final bool tappable;
  final ACUIIslandColor islandColor;

  @override
  State<_ChipPlayground> createState() => _ChipPlaygroundState();
}

class _ChipPlaygroundState extends State<_ChipPlayground> {
  int _deleted = 0;
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIChip(
          label: Text(widget.label.isEmpty ? 'Chip' : widget.label),
          variant: widget.variant,
          size: widget.size,
          islandColor: widget.islandColor,
          onDeleted: widget.deletable ? () => setState(() => _deleted++) : null,
          onTap: widget.tappable ? () => setState(() => _taps++) : null,
        ),
        const SizedBox(height: 16),
        StoryCaption('Deleted: $_deleted · taps: $_taps'),
      ],
    );
  }
}
