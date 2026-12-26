# Animal Crossing UI — Agent Guide

You are an AI coding agent working in a Flutter project that uses **Animal Crossing UI
(`animal_crossing_ui`)**, or you are helping a developer adopt it. Follow this guide to build
screens that look and behave native to the library.

- Package: `animal_crossing_ui` **v0.9.0** (Dart `^3.10.0`, Flutter `>=3.0.0`)
- Website: https://animal-crossing-ui.sazardev.stream/
- LLM guide: https://animal-crossing-ui.sazardev.stream/llms.txt
- Full LLM guide: https://animal-crossing-ui.sazardev.stream/llms-full.txt
- Hosted skill: https://animal-crossing-ui.sazardev.stream/skills/animal-crossing-ui/SKILL.md
- Component catalog: https://github.com/sazardev/animal_crossing_ui/tree/master/doc/components
- Machine manifest: https://animal-crossing-ui.sazardev.stream/.well-known/agents.json

## 1. One-command setup in a Flutter project

```sh
flutter pub add animal_crossing_ui
dart run animal_crossing_ui:setup_agent
```

The setup command is idempotent and detects existing agent folders:

- `--target auto` (default): detect `.opencode`, `.claude` and `.cursor`; install OpenCode files
  if none exist; always update the marked `AGENTS.md` block.
- `--target opencode`: `.opencode/skills/animal-crossing-ui/SKILL.md`,
  `.opencode/agents/acui-designer.md`, `.opencode/commands/acui-screen.md`.
- `--target claude`: `.claude/skills/animal-crossing-ui/SKILL.md` and
  `.claude/commands/acui-screen.md`.
- `--target cursor`: `.cursor/rules/animal-crossing-ui.mdc`.
- `--target codex`: `AGENTS.md` only.
- `--target all`: OpenCode + Claude + Cursor + `AGENTS.md`.
- Other flags: `--dir <path>`, `--dry-run`, `--no-agents-md`, `--help`, `--version`.

## 2. Rules when editing UI

1. **Single ACUI import:** `import 'package:animal_crossing_ui/animal_crossing_ui.dart';`
2. **No Material or Cupertino in ACUI screens.** Use `package:flutter/widgets.dart`,
   `package:flutter/services.dart` and ACUI widgets. Do not import `material.dart`,
   `cupertino.dart`, `Icons` or Material `Icon`.
3. **Theme ancestor required.** Wrap the app in `ACUIApp` or an `ACUITheme`. Read colors with
   `ACUITheme.of(context)`; never hardcode palette colors in widgets.
4. **Use tokens:** `ACUIColors`, `ACUIReferenceColors`, `ACUIIslandColor`, `ACUISpacing`,
   `ACUIBorderRadius`, `ACUITextStyles`, `ACUIAnimations`, `ACUIShadows`.
5. **Visual language:** flat solid surfaces, cream parchment, mint-teal primary, warm brown text,
   sunny yellow focus, 2px borders, generous radii and tactile stacked shadows. No glossy effects,
   no corporate Material look.
6. **Complete states:** default, hover, pressed, focus, disabled, loading, error, empty. Controls
   activate with Enter/Space; interactive targets ≥ 44 px; semantic labels on icon-only actions.
7. **Responsive:** verify 390×844 and 1440×900 widths. Use `Wrap`, `Flexible`, `Expanded` and
   `LayoutBuilder` to avoid Row overflow.
8. **Motion:** respect `MediaQuery.of(context).disableAnimations` in new moving widgets.
9. **Respect repo hygiene:** never edit lockfiles/generated files by hand; run format, analyzer and
   relevant tests before finishing.

## 3. Component map

| Need | Use |
| --- | --- |
| Action | `ACUIButton` — variants `primary`, `secondary`, `dashed`, `text`, `link`; sizes; `loading`, `danger`, `ghost`, `icon`, `fullWidth` |
| Text input | `ACUITextField` (sizes, `status` error/warning, `shadow`, prefix/suffix, `allowClear`), `ACUISearchBar` |
| Selection | `ACUICheckbox`, `ACUISwitch`, `ACUIRadio` / `ACUIRadioListTile`, `ACUISlider`, `ACUIDropdown<T>` |
| Rating | `ACUIStarRating` |
| Surfaces | `ACUICard` (`standard`/`dashed`/`pattern`, `islandColor`, `hoverable`, `onTap`), `ACUIContainer`, `ACUISection`, `ACUIExpansionPanel`, `ACUIListTile` |
| Typography & labels | `ACUITitle`, `ACUITag`, `ACUIChip` (legacy), `ACUIBadge`, `ACUIAvatar`, `ACUIDivider` / `ACUIVerticalDivider` |
| Collections | `ACUIListView` / `ACUIListViewBuilder`, `ACUIGridView` / `ACUIGridViewBuilder`, `ACUITable`, `ACUIDataTable` |
| Feedback | `ACUIBanner`, `ACUIAlert` + `showACUIAlert`, `ACUISnackbar` + `showACUISnackbar`, `ACUIToast` + `ACUIToastController`, `ACUITooltip` |
| Sound feedback (opt-in) | `ACUIApp(sounds: ACUISoundConfig(...))`, `ACUISoundScope`, `ACUISound`, `ACUISoundPlayer`, `ACUISounds`; optional `animal_crossing_ui_sounds` package with original sounds (`doc/sound.md`) |
| Progress & loading | `ACUILinearProgress`, `ACUIProgressIndicator`, `ACUILoadingSpinner`, `ACUISkeleton` / `ACUISkeletonText` |
| Empty state | `ACUIEmptyState` |
| Overlays | `ACUIDialog` + `showACUIDialog`, `ACUIDialogBox`, `ACUITooltip`, `ACUIModalSurface`, `ACUIModalButton` |
| Navigation | `ACUIAppBar`, `ACUITabBar` + `ACUITabView`, `ACUIBottomNavigationBar`, `ACUIDrawer` + `showACUIDrawer`, `ACUINavigationDrawer`, `ACUIMenu` + `showACUIMenu` |
| Pickers | `showACUIDatePicker`, `showACUITimePicker` (and widgets `ACUIDatePicker`, `ACUITimePicker`) |
| Screen shell | `ACUIScaffold` with `ACUIScaffoldType`: `simple`, `withDrawer`, `dashboard`, `form`, `list`, `split`, `gallery`, `chat`, `feed`, `settings` |
| Game · Island | `ACUIBellCounter`, `ACUIWeatherWidget`, `ACUISeasonalBanner`, `ACUIVillagerCard`, `ACUIFossilDisplay`, `ACUIFruitCounter`, `ACUICatalogCard`, `ACUIMessageBottle`, `ACUINookPhone`, `ACUIProgressTracker`, `ACUIAchievementBadge`, `ACUIInventoryGrid`, `ACUIReactionWheel` |

## 4. Recipes

### App shell and theme

```dart
ACUIApp(
  title: 'My Island',
  theme: ACUIThemePresets.island(),
  darkTheme: ACUIThemePresets.island(dark: true),
  home: ACUIScaffold(
    type: ACUIScaffoldType.withDrawer,
    title: 'Home',
    drawer: ACUIDrawer(
      sections: [
        ACUIDrawerSection(
          items: [
            ACUIDrawerItem(title: 'Home', isSelected: true, onTap: () {}),
            ACUIDrawerItem(title: 'Settings', onTap: () {}),
          ],
        ),
      ],
    ),
    child: const Center(child: Text('Welcome!')),
  ),
)
```

### Data table with search, selection and sorting

```dart
ACUIDataTable<Villager>(
  columns: [
    const ACUITableColumn<Villager>(key: 'name', label: 'Name', sortable: true),
    ACUITableColumn<Villager>(
      key: 'personality',
      label: 'Personality',
      cellBuilder: (v) => ACUITag(label: Text(v.personality.name)),
    ),
  ],
  rows: villagers,
  rowBuilder: (row, column) => row.name,
  searchable: true,
  searchFilter: (row, query) =>
      row.name.toLowerCase().contains(query.toLowerCase()),
  selectable: true,
  onSelectionChanged: (rows) {},
  onSort: (key, direction) {},
)
```

### Theme presets

`island`, `isabelle`, `tomNook`, `kkSlider`, `celeste`, `blathers`, `timmyTommy`, `spring`,
`summer`, `autumn`, `winter`, `pastel`, `vibrant`, `highContrast`. Every preset accepts
`dark: true`. Use `ACUIThemePresets.getTheme(name, dark: bool)` for dynamic themes,
`ACUIThemePresets.custom(primaryColor:, backgroundColor:, textColor:)` for a brand palette,
and `ACUIThemePresets.monochromatic(baseColor:)` for a single-color scheme.

### Overlays

```dart
final confirmed = await showACUIAlert(
  context: context,
  title: 'Move out?',
  message: 'This villager will leave your island.',
  confirmText: 'Move out',
  cancelText: 'Stay',
);
```

## 5. Common pitfalls

- `ACUIScaffold` layouts `gallery`, `dashboard`, `list`, `settings` take `children`; `simple`,
  `withDrawer`, `form`, `split` take `child`; `split` also accepts `sidebarContent`. `chat` and
  `feed` accept builders/callbacks.
- `ACUIDrawer` takes `sections: [ACUIDrawerSection(items: [...])]`, not a flat `items` list.
- `showACUISnackbar(context: context, message: '...')` returns `void`, not a Future.
- There is no Material `Theme`, `Icons` or `Icon` in `widgets.dart`; use ACUI tokens and
  `ACUIIcon`/painted widgets.
- Avoid unbounded-width `Row` children; use `Expanded`/`Flexible`/`Wrap`.

## 6. Verification

```sh
dart format lib test
flutter analyze
flutter test
```

Review the live docs when unsure:
[component catalog](https://github.com/sazardev/animal_crossing_ui/tree/master/doc/components) ·
[API reference](https://pub.dev/documentation/animal_crossing_ui/latest/) ·
[live demo](https://animal-crossing-ui.sazardev.stream/demo/) ·
[Widgetbook](https://animal-crossing-ui.sazardev.stream/storybook/)
