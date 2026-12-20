import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildListViewStories() {
  return WidgetbookComponent(
    name: 'ACUIListView',
    useCases: [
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

WidgetbookComponent buildGridViewStories() {
  return WidgetbookComponent(
    name: 'ACUIGridView',
    useCases: [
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

Widget _gridItemBuilder(BuildContext context, int index) {
  return ACUICard(child: Center(child: Text('Slot ${index + 1}')));
}
