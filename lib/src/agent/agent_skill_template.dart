/// Canonical Agent Skill content installed by `setup_agent`.
library;

/// Markdown for `.opencode/skills/animal-crossing-ui/SKILL.md` and
/// `.claude/skills/animal-crossing-ui/SKILL.md`.
const String acuiAgentSkillMarkdown = '''---
name: animal-crossing-ui
description: Build or refactor Flutter screens with Animal Crossing UI (ACUI), the cozy, Material-free widget library. Use when a project depends on animal_crossing_ui, when asked for Animal Crossing / island / cozy UI, or when replacing Material or Cupertino widgets with ACUI components and design tokens.
---

# Animal Crossing UI (ACUI)

ACUI is a standalone, flat, rounded Flutter design language inspired by island life.
It is built only from Flutter primitives — never Material or Cupertino — and bundles
the Nunito typeface. Current package line: `animal_crossing_ui` 0.8.x.

## When to use this skill

- The project depends on `animal_crossing_ui` or a screen should use the Animal Crossing UI look.
- You are replacing Material/Cupertino widgets with custom ACUI widgets.
- You need a cohesive palette, scaffold layout, data table, dialog or game-like widget.
- You are reviewing UI code for hardcoded colors, stray Material imports or missing states.

## Non-negotiable rules

1. **One import for ACUI:** `import 'package:animal_crossing_ui/animal_crossing_ui.dart';`
2. **No Material or Cupertino in app UI code.** Use `package:flutter/widgets.dart`,
   `package:flutter/services.dart` and ACUI components. Avoid `Icon`/`Icons`; use
   `ACUIIcon` with an available icon font, painted ACUI widgets or plain text glyphs.
3. **Wrap the app in `ACUIApp` or an `ACUITheme` ancestor** so widgets inherit the active
   `ACUIThemeData`. Typical setup:
   `ACUIApp(theme: ACUIThemePresets.island(), darkTheme: ACUIThemePresets.island(dark: true), home: ...)`.
4. **Use tokens, not magic values:** colors from `ACUITheme.of(context)`,
   `ACUIColors`, `ACUIReferenceColors` or `ACUIIslandColor`; spacing from `ACUISpacing`;
   radii from `ACUIBorderRadius`; text from `ACUITextStyles`; motion from
   `ACUIAnimations`; shadows from `ACUIShadows`. Override per widget with its color props.
5. **Flat with soft depth.** Prefer solid colors, 2px warm borders, rounded corners and
   tactile stacked shadows. Avoid glossy effects, neon and stock Material styling.
6. **States and accessibility:** handle hover/pressed/focus/disabled/loading/error/empty;
   keep touch targets ≥ 44 px, visible focus rings and semantic labels. Controls activate
   with Enter/Space and expose button/toggle semantics.
7. **Layout resilience:** test 390×844 phone and 1440×900 desktop widths. Wrap action rows
   in `Wrap` or `Flexible`/`Expanded`; never assume unbounded width in a `Row`.
8. **Motion:** respect `MediaQuery.of(context).disableAnimations` in new moving widgets.
9. **Keep changes focused:** do not edit lockfiles or generated files by hand; do not
   introduce a new UI dependency when an ACUI widget already exists.

## Component map

| Need | ACUI component |
| --- | --- |
| Actions | `ACUIButton` (primary, secondary, dashed, text, link; sizes; loading/danger/ghost/icon/fullWidth) |
| Text input | `ACUITextField` (sizes, status error/warning, shadow, prefix/suffix, allowClear), `ACUISearchBar` |
| Selection | `ACUICheckbox`, `ACUISwitch`, `ACUIRadio` / `ACUIRadioListTile`, `ACUISlider`, `ACUIDropdown` |
| Rating | `ACUIStarRating` |
| Surfaces | `ACUICard` (standard, dashed, pattern; islandColor; hoverable; onTap), `ACUIContainer`, `ACUISection`, `ACUIExpansionPanel`, `ACUIListTile` |
| Typography & labels | `ACUITitle`, `ACUITag`, `ACUIChip` (legacy), `ACUIBadge`, `ACUIAvatar`, `ACUIDivider` / `ACUIVerticalDivider` |
| Collections | `ACUIListView` / `ACUIListViewBuilder`, `ACUIGridView` / `ACUIGridViewBuilder`, `ACUITable`, `ACUIDataTable` |
| Feedback | `ACUIBanner`, `ACUIAlert` + `showACUIAlert`, `ACUISnackbar` + `showACUISnackbar`, `ACUIToast` + `ACUIToastController`, `ACUITooltip` |
| Progress & loading | `ACUILinearProgress`, `ACUIProgressIndicator`, `ACUILoadingSpinner`, `ACUISkeleton` / `ACUISkeletonText` |
| Empty state | `ACUIEmptyState` |
| Overlays | `ACUIDialog` + `showACUIDialog`, `ACUIDialogBox`, `ACUITooltip`, `ACUIModalSurface`, `ACUIModalButton` |
| Navigation | `ACUIAppBar`, `ACUITabBar` + `ACUITabView`, `ACUIBottomNavigationBar`, `ACUIDrawer` + `showACUIDrawer`, `ACUINavigationDrawer`, `ACUIMenu` + `showACUIMenu` |
| Pickers | `ACUIDatePicker` + `showACUIDatePicker`, `ACUITimePicker` + `showACUITimePicker` |
| Screen layouts | `ACUIScaffold` with `ACUIScaffoldType`: simple, withDrawer, dashboard, form, list, split, gallery, chat, feed, settings |
| Tables | `ACUITable`, `ACUIDataTable` + `ACUITableColumn`, `ACUITableUtils`, `ACUITableColumnBuilder` |
| Game · Island | `ACUIBellCounter`, `ACUIWeatherWidget`, `ACUISeasonalBanner`, `ACUIVillagerCard`, `ACUIFossilDisplay`, `ACUIFruitCounter`, `ACUICatalogCard`, `ACUIMessageBottle`, `ACUINookPhone`, `ACUIProgressTracker`, `ACUIAchievementBadge`, `ACUIInventoryGrid`, `ACUIReactionWheel` |

## Quick start

```dart
import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

class IslandHome extends StatelessWidget {
  const IslandHome({super.key});

  @override
  Widget build(BuildContext context) {
    return ACUIScaffold(
      type: ACUIScaffoldType.simple,
      title: 'Island Home',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ACUITitle('Good morning!', variant: ACUITitleVariant.ribbon),
                const SizedBox(height: ACUISpacing.sm),
                Text(
                  'Your island is looking cozy today.',
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: ACUITheme.of(context).bodyTextColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUIButton(
                  onPressed: () {},
                  child: const Text('Explore'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

## Theming

- Presets: `ACUIThemePresets.island()`, `isabelle()`, `tomNook()`, `kkSlider()`,
  `celeste()`, `blathers()`, `timmyTommy()`, `spring()`, `summer()`, `autumn()`,
  `winter()`, `pastel()`, `vibrant()`, `highContrast()`. Every preset accepts `dark: true`.
- Dynamic lookup: `ACUIThemePresets.getTheme('autumn', dark: true)`.
- Custom brand theme: `ACUIThemePresets.custom(primaryColor: ..., backgroundColor: ..., textColor: ...)`.
- Single-color palette: `ACUIThemePresets.monochromatic(baseColor: ...)`.
- Read tokens in widgets with `ACUITheme.of(context)`; shared reference constants live in
  `ACUIColors`, `ACUIReferenceColors` and `ACUIIslandColor`.

## Data table pattern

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

## Pitfalls to check

- `ACUIScaffold.type == gallery||dashboard||list||settings` expect `children`, while
  `simple||withDrawer||form||split` expect `child` (and `split` also takes `sidebarContent`).
- `ACUIDrawer` takes `sections: [ACUIDrawerSection(items: [...])]`, not a flat `items` list.
- `ACUIShowDialog` helpers are `showACUIDialog`, `showACUIAlert`, `showACUISnackbar`,
  `showACUIDrawer`, `showACUIMenu`, `showACUIDatePicker`, `showACUITimePicker`.
- Theme extension classes (`Theme`, `Icon`, `Icons`) do not exist in `widgets.dart`;
  don't import Material just to satisfy a habit.
- Whenever you add or change UI, run the project's format, analyzer and widget tests.

## References

- Component catalog: https://github.com/sazardev/animal_crossing_ui/tree/master/doc/components
- LLM guide: https://animal-crossing-ui.sazardev.stream/llms.txt
- Agent guide: https://animal-crossing-ui.sazardev.stream/agents.md
- Live example app: https://animal-crossing-ui.sazardev.stream/demo/
- Widgetbook: https://animal-crossing-ui.sazardev.stream/storybook/
- API docs: https://pub.dev/documentation/animal_crossing_ui/latest/
- Package: https://pub.dev/packages/animal_crossing_ui
''';
