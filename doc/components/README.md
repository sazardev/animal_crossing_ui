# Component catalog

Reference documentation for every public component in **Animal Crossing UI**.
Each entry covers purpose, key properties, variants, code examples and
accessibility notes.

The catalog is organized into the same five component families used by the
Widgetbook storybook, plus a Foundations & Primitives category (the
`ACUIApp` shell, `ACUIThemePresets` theme gallery and the shared primitives
below):

| Family | Components | Guide |
| --- | --- | --- |
| **Actions & Inputs** | `ACUIButton`, `ACUITextField`, `ACUISearchBar`, `ACUIDropdown`, `ACUISwitch`, `ACUICheckbox`, `ACUIRadio`, `ACUIRadioListTile`, `ACUISlider`, `ACUIStarRating` | [actions-and-inputs.md](actions-and-inputs.md) |
| **Display** | `ACUICard`, `ACUITitle`, `ACUITag`, `ACUIChip`, `ACUIBadge`, `ACUIAvatar`, `ACUIDivider`, `ACUIVerticalDivider`, `ACUIContainer`, `ACUISection`, `ACUIListView`, `ACUIListViewBuilder`, `ACUIGridView`, `ACUIGridViewBuilder`, `ACUIListTile`, `ACUIExpansionPanel`, `ACUITable`, `ACUIDataTable`, `ACUISkeleton`, `ACUISkeletonText`, `ACUIEmptyState` | [display.md](display.md) |
| **Feedback & Overlays** | `ACUIBanner`, `ACUIAlert`, `ACUIDialog`, `ACUIDialogBox`, `ACUISnackbar`, `ACUIToast`, `ACUITooltip`, `ACUILinearProgress`, `ACUIProgressIndicator`, `ACUILoadingSpinner` | [feedback-and-overlays.md](feedback-and-overlays.md) |
| **Navigation & Pickers** | `ACUITabBar`, `ACUITabView`, `ACUIAppBar`, `ACUIBottomNavigationBar`, `ACUIDrawer`, `ACUINavigationDrawer`, `ACUIMenu`, `ACUIScaffold`, `ACUIDatePicker`, `ACUITimePicker` | [navigation-and-pickers.md](navigation-and-pickers.md) |
| **Game · Island** | `ACUIBellCounter`, `ACUIWeatherWidget`, `ACUISeasonalBanner`, `ACUIVillagerCard`, `ACUIFossilDisplay`, `ACUIFruitCounter`, `ACUICatalogCard`, `ACUIMessageBottle`, `ACUINookPhone`, `ACUIProgressTracker`, `ACUIAchievementBadge`, `ACUIInventoryGrid`, `ACUIReactionWheel` | [game-and-island.md](game-and-island.md) |
| **Shared primitives** | `ACUIHoverBuilder`, `ACUIIcon`, `ACUIModalSurface`, `ACUIModalButton`, `ACUIBlobClipper`, `ACUIDialogCloseButton` | [primitives.md](primitives.md) |
| **Sound feedback** | `ACUISound`, `ACUISoundPlayer`, `ACUISilentSoundPlayer`, `ACUISoundConfig`, `ACUISoundScope`, `ACUISounds` | [../sound.md](../sound.md) |

## Common conventions

- **Single import.** Every widget, enum and helper lives in the package
  barrel:

  ```dart
  import 'package:animal_crossing_ui/animal_crossing_ui.dart';
  ```

- **Theme ancestor required.** Components read colors, typography, radii and
  motion from `ACUITheme.of(context)`. Wrap your app in `ACUIApp` or provide an
  `ACUITheme` ancestor (see the [README](../../README.md#quick-start)).
- **No Material or Cupertino.** Widgets are built from `widgets.dart` and
  `painting.dart` primitives. Use `ACUIIcon` for font glyphs and
  `ACUIButton`/`ACUITag`/`ACUIListTile` for interaction instead of Material
  controls.
- **Design tokens.** Use `ACUISpacing`, `ACUIBorderRadius`, `ACUIShadows`,
  `ACUIAnimations`, `ACUITextStyles` and `ACUIReferenceColors` instead of
  hard-coded values.
- **Theming.** All default colors come from the active `ACUIThemeData` preset
  and can be overridden per widget with the color properties documented on
  each component.
- **Live preview.** Run the [storybook](../../storybook/README.md) to try every
  component with knobs, theme presets, viewports and text scaling.

## Choosing a component

| Need | Start with |
| --- | --- |
| Trigger an action | `ACUIButton` |
| Collect text input | `ACUITextField`, `ACUISearchBar` |
| Pick one option | `ACUIDropdown`, `ACUIRadio`/`ACUIRadioListTile` |
| Toggle settings | `ACUISwitch`, `ACUICheckbox` |
| Choose a numeric value | `ACUISlider`, `ACUIStarRating` |
| Group content | `ACUICard`, `ACUISection`, `ACUIContainer` |
| Show collections | `ACUIListView`, `ACUIGridView`, `ACUITable`, `ACUIDataTable` |
| Loud inline feedback | `ACUIBanner` |
| Transient feedback | `ACUISnackbar`, `ACUIToast` |
| Blocking confirmation | `ACUIAlert`, `ACUIDialog` |
| Show progress | `ACUILinearProgress`, `ACUIProgressIndicator`, `ACUILoadingSpinner` |
| Build a screen | `ACUIScaffold` + `ACUIAppBar`/`ACUIBottomNavigationBar` |
| Add island flavor | `ACUIBellCounter`, `ACUIVillagerCard`, `ACUINookPhone` |
