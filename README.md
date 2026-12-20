# Animal Crossing UI

**Cozy, friendly Flutter interfaces inspired by island life.**

A standalone design language and widget library for Flutter: flat, rounded, warm, and built entirely on Flutter primitives — no Material or Cupertino required.

[![CI](https://github.com/sazardev/animal_crossing_ui/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/sazardev/animal_crossing_ui/actions/workflows/ci.yml)
[![pub package](https://img.shields.io/pub/v/animal_crossing_ui.svg)](https://pub.dev/packages/animal_crossing_ui)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)
[![Flutter](https://img.shields.io/badge/Flutter-3.0%2B-blue.svg)](https://flutter.dev/)

![Banner Logo](assets/banner.png)

> **🌱 Status: actively revived.** After a quiet stretch, Animal Crossing UI is back in active development.
> A refreshed design language is on the way — updated palette and tokens, bundled Nunito typography,
> rebuilt core widgets, new data-display primitives, a widget test suite, and an updated example app.
> Expect the `0.x` API to keep evolving until it stabilizes. Star or watch the repo to follow along,
> and see the [roadmap](#roadmap--the-road-ahead) below.

## The Idea

Most UI kits make apps look corporate. Animal Crossing UI starts from a different question:
*does this make the user feel welcome?*

The project treats Animal Crossing's interface style as an **emotional design language**, not a skin:

- **Flat, with soft depth cues** — clean paper-like surfaces, no glossy gradients, with crisp borders and gentle layered buttons.
- **Rounded everything** — generous radii on every interactive element.
- **Warm palette** — cream parchment, mint-teal, soft browns, and sunny focus rings.
- **Friendly type** — Nunito at comfortable sizes, bundled with the package.
- **Gentle motion** — short, eased transitions and clear hover, press, and focus feedback.
- **Accessible by default** — focus rings, contrast-aware text, and semantic structure.

Every widget is built from scratch so the whole app shares one cohesive visual language, independent of
Material Design and Cupertino. The full design guide lives in [PHILOSOPHY.md](PHILOSOPHY.md).

## Why ACUI?

- **60+ custom widgets** — from buttons and forms to navigation, dialogs, data tables, and island-themed components.
- **15 built-in palettes + custom builder** — character, seasonal, and utility themes, each with light and dark variants.
- **Zero Material/Cupertino dependency** — only `flutter_svg` is required at runtime, and Nunito ships with the package.
- **Complete toolkit** — responsive helpers, validators, layout presets, page transitions, and design tokens (`ACUISpacing`, `ACUIBorderRadius`, `ACUITextStyles`).
- **Island-inspired extras** — bell counters, villager cards, dialog boxes, inventory grids, and more for playful and game-like UIs.
- **Example app included** — every component demonstrated in one interactive showcase.

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  animal_crossing_ui: ^0.7.0
```

Then run:

```bash
flutter pub get
```

**Requirements:** Dart SDK `^3.10.0`, Flutter `>=3.0.0`. Works on Android, iOS, web, Windows, macOS, and Linux.

## Quick Start

```dart
import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      title: 'My Island',
      theme: ACUIThemePresets.island(),
      darkTheme: ACUIThemePresets.island(dark: true),
      home: ACUIScaffold(
        type: ACUIScaffoldType.simple,
        title: 'Welcome',
        child: Center(
          child: ACUIButton(
            onPressed: () {},
            child: const Text('Get Started'),
          ),
        ),
      ),
    );
  }
}
```

`ACUIApp` follows the system brightness and picks `theme` or `darkTheme` automatically.
`ACUIScaffold` ships 10 ready-made screen architectures: `simple`, `withDrawer`, `dashboard`, `form`,
`list`, `split`, `gallery`, `chat`, `feed`, and `settings`.

## Themes

Every preset is a function that accepts `dark: true`, and the built-in palettes cover:

| Family | Presets |
| --- | --- |
| Character | `island`, `isabelle`, `tomNook`, `kkSlider`, `celeste`, `blathers`, `timmyTommy` |
| Seasonal | `spring`, `summer`, `autumn`, `winter` |
| Utility | `monochromatic` (from a base color), `highContrast`, `pastel`, `vibrant` |

`island()` is the reference palette: cream parchment, mint-teal primary, warm brown text, and yellow focus rings.

Create your own from a single brand color:

```dart
final brandTheme = ACUIThemePresets.custom(
  primaryColor: const Color(0xFF19C8B9),
  backgroundColor: const Color(0xFFF8F8F0),
  textColor: const Color(0xFF794F27),
);
```

Or pick a theme dynamically by name:

```dart
final theme = ACUIThemePresets.getTheme('autumn', dark: false);
```

Read the active theme anywhere in the tree:

```dart
final theme = ACUITheme.of(context);
```

## What's Inside

- **Core & layout** — `ACUIApp`, `ACUITheme`, `ACUIScaffold` (10 presets), `ACUICard`, `ACUIContainer`, `ACUISection`, `ACUIExpansionPanel`, `ACUIListView`, `ACUIGridView`, `ACUITitle`, `ACUITag`.
- **Inputs & forms** — `ACUIButton`, `ACUITextField`, `ACUICheckbox`, `ACUISwitch`, `ACUIRadio`, `ACUISlider`, `ACUIDropdown`, `ACUISearchBar`, `ACUIDatePicker`, `ACUITimePicker`.
- **Navigation** — `ACUIAppBar`, `ACUIBottomNavigationBar`, `ACUIDrawer`, `ACUINavigationDrawer`, `ACUITabBar`, `ACUITabView`, plus `ACUIPageTransition` routes.
- **Feedback & overlays** — `ACUIDialog`, `ACUIAlert`, `ACUIMenu`, `ACUIBanner`, `ACUISnackbar`, `ACUIToast`, `ACUITooltip`, `ACUILoadingSpinner`, `ACUIProgressIndicator`, `ACUILinearProgress`, `ACUISkeleton`, `ACUIEmptyState`.
- **Data display** — `ACUIListTile`, `ACUIChip`, `ACUIBadge`, `ACUIAvatar`, `ACUITable`, `ACUIDataTable` (pagination, search, selection, sorting).
- **Island-inspired** — `ACUIBellCounter`, `ACUIDialogBox`, `ACUIStarRating`, `ACUIInventoryGrid`, `ACUICatalogCard`, `ACUIReactionWheel`, `ACUIWeatherWidget`, `ACUIFossilDisplay`, `ACUIFruitCounter`, `ACUIMessageBottle`, `ACUISeasonalBanner`, `ACUINookPhone`, `ACUIVillagerCard`, `ACUIProgressTracker`, `ACUIAchievementBadge`.
- **Utilities** — `ACUIResponsive`, `ACUIValidators`, `ACUILayouts`, `ACUIPageTransition`, `ACUISpacing`, `ACUIBorderRadius`, `ACUITextStyles`, `ACUIColors`, `ACUIAnimations`, `ACUIShadows`.

A few quick examples:

```dart
// Design tokens keep spacing and shape consistent
Padding(
  padding: const EdgeInsets.all(ACUISpacing.md), // 16
  child: ACUICard(
    child: ACUIBanner(
      type: ACUIBannerType.success,
      message: 'Island rating: 5 stars!',
    ),
  ),
)

// Pre-built form layout + validation helpers
ACUILayouts.form(
  children: [
    ACUITextField(placeholder: 'Island name'),
    ACUIButton(onPressed: submit, child: const Text('Create island')),
  ],
)

final error = ACUIValidators.email(input); // null when valid
final strength = ACUIValidators.passwordStrength(password); // 0–4
```

## Example App

The repository includes a full showcase app with a theme switcher, component gallery, scaffolds,
data tables, forms, dialogs, transitions, and utilities:

```bash
cd example
flutter run
```

## Storybook

A dedicated [Widgetbook](https://widgetbook.io) catalog lives in `storybook/` for browsing and
testing components in isolation. Stories include live knobs, viewport presets, ACUI theme switching,
text scaling, zoom and the widget inspector:

```bash
cd storybook
flutter pub get
flutter run -d chrome   # or: flutter run -d linux
```

The catalog is grouped into **Actions & Inputs**, **Display**, **Feedback & Overlays**,
**Navigation & Pickers** and **Game · Island**. Build a static web version with
`flutter build web --release`.

> The Widgetbook workbench is a development tool isolated in `storybook/`; the published package
> in `lib/` remains Material/Cupertino-free.

## Roadmap — The Road Ahead

ACUI is in the middle of a revival, not a maintenance loop. Roughly in order:

**In progress**
- Reference palette and token overhaul across the component library
- Bundled Nunito typography and self-contained SVG icons
- New primitives: `ACUIDataTable`, `ACUISkeleton`, `ACUITag`, `ACUITitle`, and modal building blocks
- Widget test coverage and an expanded example app (Linux and web included)

**Next**
- Finish migrating every widget to the reference tokens and motion system
- Accessibility pass: semantics, keyboard focus, contrast, and reduced-motion support
- Cookbook-style documentation with recipes for common screens
- API stabilization on the road to `1.0`

**Get involved**
- Try the example app and report rough edges or missing components in [Issues](https://github.com/sazardev/animal_crossing_ui/issues)
- Ask questions, share ideas, and show your work in [Discussions](https://github.com/sazardev/animal_crossing_ui/discussions)
- Open a PR with a fix, a theme, or a component — contributions are very welcome
- Share the project with other Flutter developers who want their apps to feel warmer

## Contributing

Animal Crossing UI is open source and built in the open. Contributions of every size are welcome —
bug reports, themes, widgets, docs, and tests.

```bash
flutter pub get
flutter analyze
flutter test
cd example && flutter run
```

Read [CONTRIBUTING.md](CONTRIBUTING.md) for setup, design guidelines, and the PR process.
Please follow our [Code of Conduct](CODE_OF_CONDUCT.md), and report security issues privately
according to [SECURITY.md](SECURITY.md). See [CHANGELOG.md](CHANGELOG.md) for release history.

## Documentation & Links

- **API reference:** [pub.dev/documentation/animal_crossing_ui](https://pub.dev/documentation/animal_crossing_ui/latest/)
- **Design philosophy:** [PHILOSOPHY.md](PHILOSOPHY.md)
- **Example app:** [example/](example/)
- **Contributing guide:** [CONTRIBUTING.md](CONTRIBUTING.md)
- **Code of Conduct:** [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
- **Security policy:** [SECURITY.md](SECURITY.md)
- **Issues & ideas:** [GitHub Issues](https://github.com/sazardev/animal_crossing_ui/issues)
- **Community:** [GitHub Discussions](https://github.com/sazardev/animal_crossing_ui/discussions)
- **Source:** [github.com/sazardev/animal_crossing_ui](https://github.com/sazardev/animal_crossing_ui)

## License

MIT — see [LICENSE](LICENSE).

This is an unofficial fan project inspired by Nintendo's Animal Crossing series. It is not affiliated with or endorsed by Nintendo.

---

Built with care for the Flutter community. May your code be as delightful as a 5-star island.
