import 'package:widgetbook/widgetbook.dart';

import 'stories/actions/button_stories.dart';
import 'stories/actions/input_stories.dart';
import 'stories/actions/range_stories.dart';
import 'stories/actions/selection_stories.dart';
import 'stories/display/collections_stories.dart';
import 'stories/display/data_stories.dart';
import 'stories/display/primitives_stories.dart';
import 'stories/display/surface_stories.dart';
import 'stories/feedback/notice_stories.dart';
import 'stories/feedback/progress_stories.dart';
import 'stories/game/collection_stories.dart';
import 'stories/game/world_stories.dart';
import 'stories/navigation/navigation_stories.dart';

/// Navigation tree for the ACUI Widgetbook catalog.
List<WidgetbookNode> buildStorybookDirectories() {
  return [
    WidgetbookCategory(
      name: 'Actions & Inputs',
      children: [
        buildButtonStories(),
        buildTextFieldStories(),
        buildSearchBarStories(),
        buildDropdownStories(),
        buildSwitchStories(),
        buildCheckboxStories(),
        buildRadioStories(),
        buildSliderStories(),
        buildStarRatingStories(),
      ],
    ),
    WidgetbookCategory(
      name: 'Display',
      children: [
        buildCardStories(),
        buildTitleStories(),
        buildTagStories(),
        buildChipStories(),
        buildBadgeStories(),
        buildAvatarStories(),
        buildDividerStories(),
        buildContainerStories(),
        buildSectionStories(),
        buildListViewStories(),
        buildGridViewStories(),
        buildListTileStories(),
        buildExpansionPanelStories(),
        buildTableStories(),
        buildDataTableStories(),
        buildSkeletonStories(),
        buildEmptyStateStories(),
      ],
    ),
    WidgetbookCategory(
      name: 'Feedback & Overlays',
      children: [
        buildBannerStories(),
        buildAlertStories(),
        buildDialogStories(),
        buildDialogBoxStories(),
        buildSnackbarStories(),
        buildToastStories(),
        buildTooltipStories(),
        buildLinearProgressStories(),
        buildProgressIndicatorStories(),
        buildLoadingSpinnerStories(),
      ],
    ),
    WidgetbookCategory(
      name: 'Navigation & Pickers',
      children: [
        buildTabBarStories(),
        buildAppBarStories(),
        buildBottomNavigationStories(),
        buildDrawerStories(),
        buildNavigationDrawerStories(),
        buildMenuStories(),
        buildScaffoldStories(),
        buildDatePickerStories(),
        buildTimePickerStories(),
      ],
    ),
    WidgetbookCategory(
      name: 'Game · Island',
      children: [
        buildBellCounterStories(),
        buildWeatherStories(),
        buildSeasonalBannerStories(),
        buildVillagerCardStories(),
        buildFossilDisplayStories(),
        buildFruitCounterStories(),
        buildCatalogCardStories(),
        buildMessageBottleStories(),
        buildNookPhoneStories(),
        buildProgressTrackerStories(),
        buildAchievementBadgeStories(),
        buildInventoryGridStories(),
        buildReactionWheelStories(),
      ],
    ),
  ];
}
