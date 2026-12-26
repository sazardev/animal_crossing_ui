import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildListViewStories() {
  return WidgetbookComponent(
    name: 'ACUIListView',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final horizontal = context.knobs.boolean(
            label: 'Horizontal',
            initialValue: false,
          );
          final itemCount = context.knobs.int.slider(
            label: 'Items',
            initialValue: 3,
            min: 1,
            max: 5,
          );
          final spacing = context.knobs.double.slider(
            label: 'Spacing',
            initialValue: 8,
            min: 0,
            max: 20,
            divisions: 10,
            precision: 0,
          );
          return StoryCanvas(
            child: SizedBox(
              height: horizontal ? 56 : 210,
              child: ACUIListView(
                scrollDirection: horizontal ? Axis.horizontal : Axis.vertical,
                spacing: spacing,
                children: [
                  for (var i = 0; i < itemCount; i++)
                    if (horizontal)
                      ACUITag(
                        label: Text('Tag ${i + 1}'),
                        islandColor: _tagColors[i % _tagColors.length],
                      )
                    else
                      ACUICard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Text('List entry ${i + 1}'),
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
                const StorySection(
                  label: 'HORIZONTAL TAGS',
                  child: SizedBox(
                    height: 40,
                    child: ACUIListView(
                      scrollDirection: Axis.horizontal,
                      spacing: ACUISpacing.sm,
                      children: [
                        ACUITag(
                          label: Text('Fishing'),
                          islandColor: ACUIIslandColor.appTeal,
                        ),
                        ACUITag(
                          label: Text('Bugs'),
                          islandColor: ACUIIslandColor.appGreen,
                        ),
                        ACUITag(
                          label: Text('Fossils'),
                          islandColor: ACUIIslandColor.brown,
                        ),
                        ACUITag(
                          label: Text('Art'),
                          islandColor: ACUIIslandColor.appPink,
                        ),
                        ACUITag(
                          label: Text('Diving'),
                          islandColor: ACUIIslandColor.appBlue,
                        ),
                      ],
                    ),
                  ),
                ),
                StorySection(
                  label: 'BUILDER LIST',
                  child: SizedBox(
                    height: 200,
                    child: ACUIListViewBuilder(
                      itemCount: 6,
                      spacing: ACUISpacing.sm,
                      itemBuilder: (context, index) => ACUICard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Text('Island project ${index + 1}'),
                      ),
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

WidgetbookComponent buildListViewBuilderStories() {
  return WidgetbookComponent(
    name: 'ACUIListViewBuilder',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final horizontal = context.knobs.boolean(
            label: 'Horizontal',
            initialValue: false,
          );
          final itemCount = context.knobs.int.slider(
            label: 'Item count',
            initialValue: 5,
            min: 0,
            max: 10,
          );
          final spacing = context.knobs.double.slider(
            label: 'Spacing',
            initialValue: 8,
            min: 0,
            max: 20,
            divisions: 10,
            precision: 0,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: horizontal ? 56 : 200,
                  child: ACUIListViewBuilder(
                    itemCount: itemCount,
                    spacing: spacing,
                    scrollDirection: horizontal
                        ? Axis.horizontal
                        : Axis.vertical,
                    itemBuilder: (context, index) => horizontal
                        ? ACUITag(
                            label: Text('Pocket ${index + 1}'),
                            islandColor: _tagColors[index % _tagColors.length],
                          )
                        : ACUICard(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Text('Generated row ${index + 1}'),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                StoryCaption('Lazy builder · $itemCount items'),
              ],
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
                  label: 'EMPTY',
                  child: SizedBox(
                    height: 60,
                    child: ACUIListViewBuilder(
                      itemCount: 0,
                      itemBuilder: _builderItem,
                    ),
                  ),
                ),
                StorySection(
                  label: 'HORIZONTAL',
                  child: SizedBox(
                    height: 64,
                    child: ACUIListViewBuilder(
                      itemCount: 6,
                      spacing: 8,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: _builderItem,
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

Widget _builderItem(BuildContext context, int index) {
  return Center(
    child: ACUITag(
      label: Text('Slot ${index + 1}'),
      islandColor: _tagColors[index % _tagColors.length],
    ),
  );
}

WidgetbookComponent buildGridViewStories() {
  return WidgetbookComponent(
    name: 'ACUIGridView',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final itemCount = context.knobs.int.slider(
            label: 'Items',
            initialValue: 4,
            min: 1,
            max: 8,
          );
          final columns = context.knobs.int.slider(
            label: 'Columns',
            initialValue: 2,
            min: 1,
            max: 4,
          );
          final aspectRatio = context.knobs.double.slider(
            label: 'Aspect ratio',
            initialValue: 1.4,
            min: 0.8,
            max: 2.0,
            divisions: 12,
            precision: 1,
          );
          final spacing = context.knobs.double.slider(
            label: 'Spacing',
            initialValue: 12,
            min: 4,
            max: 20,
            divisions: 8,
            precision: 0,
          );
          return StoryCanvas(
            child: ACUIGridView(
              crossAxisCount: columns,
              mainAxisSpacing: spacing,
              crossAxisSpacing: spacing,
              childAspectRatio: aspectRatio,
              children: [for (var i = 0; i < itemCount; i++) _gridCard(i)],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return const StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'TWO COLUMNS',
                  child: ACUIGridView(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      ACUICard(child: Center(child: Text('Apple'))),
                      ACUICard(child: Center(child: Text('Pear'))),
                      ACUICard(child: Center(child: Text('Peach'))),
                      ACUICard(child: Center(child: Text('Cherry'))),
                    ],
                  ),
                ),
                StorySection(
                  label: 'BUILDER',
                  child: ACUIGridViewBuilder(
                    itemCount: 4,
                    crossAxisCount: 2,
                    childAspectRatio: 1.4,
                    itemBuilder: _gridItemBuilder,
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

WidgetbookComponent buildGridViewBuilderStories() {
  return WidgetbookComponent(
    name: 'ACUIGridViewBuilder',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final itemCount = context.knobs.int.slider(
            label: 'Item count',
            initialValue: 6,
            min: 0,
            max: 12,
          );
          final columns = context.knobs.int.slider(
            label: 'Columns',
            initialValue: 3,
            min: 1,
            max: 4,
          );
          final aspectRatio = context.knobs.double.slider(
            label: 'Aspect ratio',
            initialValue: 1.2,
            min: 0.8,
            max: 2.0,
            divisions: 12,
            precision: 1,
          );
          return StoryCanvas(
            child: ACUIGridViewBuilder(
              itemCount: itemCount,
              crossAxisCount: columns,
              childAspectRatio: aspectRatio,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              itemBuilder: _gridItemBuilder,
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
                  label: 'EMPTY',
                  child: ACUIGridViewBuilder(
                    itemCount: 0,
                    itemBuilder: _gridItemBuilder,
                  ),
                ),
                StorySection(
                  label: 'SINGLE COLUMN',
                  child: ACUIGridViewBuilder(
                    itemCount: 3,
                    crossAxisCount: 1,
                    childAspectRatio: 2.4,
                    itemBuilder: _gridItemBuilder,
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

const _tagColors = [
  ACUIIslandColor.appTeal,
  ACUIIslandColor.appGreen,
  ACUIIslandColor.appYellow,
  ACUIIslandColor.appPink,
  ACUIIslandColor.appBlue,
];

Widget _gridCard(int index) {
  return ACUICard(
    padding: const EdgeInsets.all(8),
    child: Center(
      child: FittedBox(fit: BoxFit.scaleDown, child: Text('Item ${index + 1}')),
    ),
  );
}

Widget _gridItemBuilder(BuildContext context, int index) {
  return ACUICard(
    padding: const EdgeInsets.all(8),
    child: Center(
      child: FittedBox(fit: BoxFit.scaleDown, child: Text('Slot ${index + 1}')),
    ),
  );
}
