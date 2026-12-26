import 'package:widgetbook/widgetbook.dart';

import 'stories/actions/button_stories.dart';
import 'stories/actions/input_stories.dart';
import 'stories/actions/range_stories.dart';
import 'stories/actions/selection_stories.dart';
import 'stories/display/collections_stories.dart';
import 'stories/display/data_stories.dart';
import 'stories/display/placeholder_stories.dart';
import 'stories/display/primitives_stories.dart';
import 'stories/display/surface_stories.dart';
import 'stories/display/table_stories.dart';
import 'stories/feedback/notice_stories.dart';
import 'stories/feedback/overlay_stories.dart';
import 'stories/feedback/progress_stories.dart';
import 'stories/foundations/modal_control_stories.dart';
import 'stories/foundations/primitives_stories.dart';
import 'stories/foundations/theme_stories.dart';
import 'stories/game/collection_stories.dart';
import 'stories/game/collectible_stories.dart';
import 'stories/game/world_stories.dart';
import 'stories/navigation/drawers_and_menu_stories.dart';
import 'stories/navigation/pickers_stories.dart';
import 'stories/navigation/scaffold_stories.dart';
import 'stories/navigation/tabs_and_bars_stories.dart';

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
        buildRadioListTileStories(),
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
        buildListViewBuilderStories(),
        buildGridViewStories(),
        buildGridViewBuilderStories(),
        buildListTileStories(),
        buildExpansionPanelStories(),
        buildTableStories(),
        buildDataTableStories(),
        buildSkeletonStories(),
        buildSkeletonTextStories(),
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
        buildTabViewStories(),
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
    WidgetbookCategory(
      name: 'Foundations & Primitives',
      children: [
        buildAppStories(),
        buildThemeStories(),
        buildHoverBuilderStories(),
        buildIconStories(),
        buildBlobClipperStories(),
        buildModalSurfaceStories(),
        buildModalButtonStories(),
        buildDialogCloseButtonStories(),
        buildVerticalDividerStories(),
        buildDrawerHeaderStories(),
        buildNavigationDrawerItemStories(),
      ],
    ),
  ];
}
