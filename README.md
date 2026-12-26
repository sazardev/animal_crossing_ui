# Animal Crossing UI

**The cozy, Material-free Flutter design system inspired by island life.**

A standalone design language and widget library for Flutter: flat, rounded, warm and built
entirely on Flutter primitives — no Material or Cupertino required. Ship interfaces that feel
like a friendly island, not corporate software.

[![Website](https://img.shields.io/badge/showcase-animal--crossing--ui.sazardev.stream-19C8B9?style=flat-square)](https://animal-crossing-ui.sazardev.stream)
[![pub package](https://img.shields.io/pub/v/animal_crossing_ui.svg)](https://pub.dev/packages/animal_crossing_ui)
[![pub points](https://img.shields.io/pub/points/animal_crossing_ui)](https://pub.dev/packages/animal_crossing_ui/score)
[![CI](https://github.com/sazardev/animal_crossing_ui/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/sazardev/animal_crossing_ui/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.0%2B-blue.svg)](https://flutter.dev/)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

![Banner Logo](assets/banner.png)

**Explore it live:** [Showcase website](https://animal-crossing-ui.sazardev.stream) ·
[Example app](https://animal-crossing-ui.sazardev.stream/demo/) ·
[Widgetbook catalog](https://animal-crossing-ui.sazardev.stream/storybook/) ·
[Component catalog](doc/components/README.md) ·
[AI guide](https://animal-crossing-ui.sazardev.stream/llms.txt)

## Why Animal Crossing UI?

Most UI kits make apps look corporate. ACUI starts from a different question:
*does this make the user feel welcome?*

- **60+ handcrafted widgets** — from buttons and forms to navigation, dialogs, data tables and
  island-themed components, all with one cohesive visual language.
- **Zero Material or Cupertino dependency** — only `flutter_svg` is required at runtime, and
  Nunito ships with the package (`uses-material-design: false`).
- **15 palettes + custom builder** — character, seasonal and utility themes, each with light and
  dark variants; build your own from one brand color.
- **72 documented components · 146 Widgetbook stories** — every component, state and all 15
  light/dark themes documented and browsable interactively in the live Demo and Storybook.
- **Flat with soft depth** — cream parchment, 2px warm borders, generous radii, yellow focus rings
  and tactile pixel-stacked shadows. No glossy effects, no Material skin.
- **Accessible by default** — visible focus rings, Enter/Space activation, semantics, WCAG-aware
  text contrast and 44px touch targets.
- **Complete toolkit** — 10 screen architectures in `ACUIScaffold`, responsive helpers,
  validators, layout presets, page transitions and full design tokens.
- **Island-inspired extras** — bell counters, villager cards, speech boxes, inventory grids,
  catalog cards, weather widgets, message bottles and more — custom-painted with `CustomPainter`.
- **Agent-ready** — one command installs ACUI skills, a designer subagent, a screen command and
  `AGENTS.md` guidance for your AI coding assistant.

### Who is it for?

Cozy games and companion apps, indie products, playful dashboards, creative tools and any Flutter
app that wants a warm, friendly identity without fighting Material defaults.

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  animal_crossing_ui: ^0.9.0
```

Or install with Flutter's package manager:

```bash
flutter pub add animal_crossing_ui
```

**Requirements:** Dart SDK `^3.10.0`, Flutter `>=3.0.0`. Works on Android, iOS, web, Windows,
macOS and Linux.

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
`ACUIScaffold` ships 10 ready-made screen architectures: `simple`, `withDrawer`, `dashboard`,
`form`, `list`, `split`, `gallery`, `chat`, `feed` and `settings`.

## Themes

Every preset accepts `dark: true`. The built-in palettes cover:

| Family | Presets |
| --- | --- |
| Character | `island`, `isabelle`, `tomNook`, `kkSlider`, `celeste`, `blathers`, `timmyTommy` |
| Seasonal | `spring`, `summer`, `autumn`, `winter` |
| Utility | `pastel`, `vibrant`, `highContrast`, plus `monochromatic` and `custom` builders |

`island()` is the reference palette: cream parchment, mint-teal primary, warm brown text and sunny
yellow focus rings.

Create your own from a single brand color:

```dart
final brandTheme = ACUIThemePresets.custom(
  primaryColor: const Color(0xFF19C8B9),
  backgroundColor: const Color(0xFFF8F8F0),
  textColor: const Color(0xFF794F27),
);
```

Or pick a theme dynamically by name, then read tokens anywhere in the tree:

```dart
final theme = ACUIThemePresets.getTheme('autumn', dark: false);
final tokens = ACUITheme.of(context);
```

## Cozy sound feedback

ACUI components can emit gentle, Animal Crossing-style sounds while keeping the core package
dependency-free. Components report semantic events (`tap`, `select`, `toggle`, `open`, `close`,
`success`, `warning`, `error`, `reward`, `bell`, `hover`) and your app decides how they sound:

```dart
import 'package:animal_crossing_ui_sounds/animal_crossing_ui_sounds.dart';

final player = ACUIAudioPlayersSoundPlayer(); // audioplayers-backed, 3-voice pool
await player.preload();

ACUIApp(
  sounds: ACUISoundConfig(
    player: player,
    enabled: true, // wire to an in-app mute switch
    playOnHover: false,
  ),
  home: const MyHome(),
);
```

No scope means silence, so tests and existing apps are unaffected. The optional companion package
[`packages/animal_crossing_ui_sounds`](packages/animal_crossing_ui_sounds) bundles an original,
synthesized marimba/kalimba pack and a player; bring your own `ACUISoundPlayer` for any other audio
backend. Full guide: [doc/sound.md](doc/sound.md).

## Showcase

The [showcase website](https://animal-crossing-ui.sazardev.stream) presents the library with real
screenshots from the Flutter apps, an interactive theme playground using the actual preset values,
and the complete component catalog — designed flat and Animal Crossing-inspired with **zero CSS
gradients**.

![Example app — game components](https://raw.githubusercontent.com/sazardev/animal_crossing_ui/master/screenshots/game-components.png)

- **Live example app:** [animal-crossing-ui.sazardev.stream/demo](https://animal-crossing-ui.sazardev.stream/demo/)
- **Live Widgetbook:** [animal-crossing-ui.sazardev.stream/storybook](https://animal-crossing-ui.sazardev.stream/storybook/)
- **Component docs:** [doc/components](doc/components/README.md) — props, variants, examples and
  accessibility notes for every component.

## What's Inside

- **Core & layout** — `ACUIApp`, `ACUITheme`, `ACUIScaffold` (10 presets), `ACUICard`,
  `ACUIContainer`, `ACUISection`, `ACUIExpansionPanel`, `ACUIListView`, `ACUIGridView`,
  `ACUITitle`, `ACUITag`.
- **Inputs & forms** — `ACUIButton`, `ACUITextField`, `ACUICheckbox`, `ACUISwitch`, `ACUIRadio`,
  `ACUISlider`, `ACUIDropdown`, `ACUISearchBar`, `ACUIDatePicker`, `ACUITimePicker`.
- **Navigation** — `ACUIAppBar`, `ACUIBottomNavigationBar`, `ACUIDrawer`,
  `ACUINavigationDrawer`, `ACUITabBar`, `ACUITabView`, `ACUIMenu`, plus `ACUIPageTransition`
  routes.
- **Feedback & overlays** — `ACUIDialog`, `ACUIAlert`, `ACUIBanner`, `ACUISnackbar`, `ACUIToast`,
  `ACUITooltip`, `ACUILoadingSpinner`, `ACUIProgressIndicator`, `ACUILinearProgress`,
  `ACUISkeleton`, `ACUIEmptyState`.
- **Cozy sound feedback (opt-in)** — `ACUISound`, `ACUISoundPlayer`, `ACUISoundScope`,
  `ACUISoundConfig`, `ACUISounds`, plus the optional `animal_crossing_ui_sounds` companion package
  with original synthesized sounds and an `audioplayers` player.
- **Data display** — `ACUIListTile`, `ACUIChip`, `ACUIBadge`, `ACUIAvatar`, `ACUITable`,
  `ACUIDataTable` (pagination, search, selection, sorting) and `ACUITableUtils`.
- **Island-inspired** — `ACUIBellCounter`, `ACUIDialogBox`, `ACUIStarRating`, `ACUIInventoryGrid`,
  `ACUICatalogCard`, `ACUIReactionWheel`, `ACUIWeatherWidget`, `ACUIFossilDisplay`,
  `ACUIFruitCounter`, `ACUIMessageBottle`, `ACUISeasonalBanner`, `ACUINookPhone`,
  `ACUIVillagerCard`, `ACUIProgressTracker`, `ACUIAchievementBadge`.
- **Utilities** — `ACUIResponsive`, `ACUIValidators`, `ACUILayouts`, `ACUIPageTransition`,
  `ACUISpacing`, `ACUIBorderRadius`, `ACUITextStyles`, `ACUIColors`, `ACUIAnimations`,
  `ACUIShadows`.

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

## AI Agents & LLM-ready

Animal Crossing UI is built to be used well by both humans and coding agents. Run one command in
your Flutter project to install ACUI guidance for your assistant:

```bash
dart run animal_crossing_ui:setup_agent
```

This idempotent command detects your existing agent setup (or defaults to OpenCode) and installs:

- **Skill** — `.opencode/skills/animal-crossing-ui/SKILL.md` (or `.claude/skills/...`) with the
  component map, tokens, theming, recipes, pitfalls and accessibility rules.
- **Designer subagent** — `.opencode/agents/acui-designer.md` for implementing cozy ACUI screens.
- **Screen command** — `.opencode/commands/acui-screen.md` (`/acui-screen <objective>`).
- **AGENTS.md guidance** — a marked, idempotent section so Codex, Cursor and other agents follow
  the same rules.

Choose targets explicitly when needed:

```bash
# OpenCode + Claude + Cursor + AGENTS.md
dart run animal_crossing_ui:setup_agent --target all

# Single ecosystem
dart run animal_crossing_ui:setup_agent --target opencode
dart run animal_crossing_ui:setup_agent --target claude
dart run animal_crossing_ui:setup_agent --target cursor
dart run animal_crossing_ui:setup_agent --target codex

# Preview changes without writing files
dart run animal_crossing_ui:setup_agent --target all --dry-run
```

Machine-readable docs for LLMs and agents:

- **LLM guide:** [animal-crossing-ui.sazardev.stream/llms.txt](https://animal-crossing-ui.sazardev.stream/llms.txt)
  and [llms-full.txt](https://animal-crossing-ui.sazardev.stream/llms-full.txt)
- **Agent guide:** [animal-crossing-ui.sazardev.stream/agents.md](https://animal-crossing-ui.sazardev.stream/agents.md)
- **Hosted skill:** [skills/animal-crossing-ui/SKILL.md](https://animal-crossing-ui.sazardev.stream/skills/animal-crossing-ui/SKILL.md)
- **Repository guide:** [AGENTS.md](AGENTS.md) and [doc/components](doc/components/README.md)

## Example App

The repository includes a full showcase app with a theme switcher, component gallery, scaffolds,
data tables, forms, dialogs, transitions and utilities:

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
**Navigation & Pickers**, **Game · Island** and **Foundations & Primitives** (app shell, theme
presets, shared primitives and responsive/visual tokens). Build a static web version with
`flutter build web --release`.

> The Widgetbook workbench is a development tool isolated in `storybook/`; the published package
> in `lib/` remains Material/Cupertino-free.

## Roadmap

- **Now** — refine reference tokens, accessibility and docs; expand the test suite and example
  app; keep the live showcase and Widgetbook catalog in sync with every release.
- **Next** — cookbook recipes for common screens, more island widgets and motion polish.
- **Toward 1.0** — API stabilization, semantic-versioning guarantees and a public deprecation
  policy.

**Get involved**

- Try the [live demo](https://animal-crossing-ui.sazardev.stream/demo/) and report rough edges or
  missing components in [Issues](https://github.com/sazardev/animal_crossing_ui/issues).
- Ask questions and share your work in [Discussions](https://github.com/sazardev/animal_crossing_ui/discussions).
- Open a PR with a fix, theme or component — contributions are very welcome.
- Share the project with Flutter developers who want their apps to feel warmer.

## Contributing

Animal Crossing UI is open source and built in the open. Contributions of every size are welcome —
bug reports, themes, widgets, docs and tests.

```bash
flutter pub get
flutter analyze
flutter test
cd example && flutter run
```

Read [CONTRIBUTING.md](CONTRIBUTING.md) for setup, design guidelines and the PR process.
Please follow our [Code of Conduct](CODE_OF_CONDUCT.md), and report security issues privately
according to [SECURITY.md](SECURITY.md). See [CHANGELOG.md](CHANGELOG.md) for release history.

## Documentation & Links

- **Showcase website:** [animal-crossing-ui.sazardev.stream](https://animal-crossing-ui.sazardev.stream)
- **Live demo:** [animal-crossing-ui.sazardev.stream/demo](https://animal-crossing-ui.sazardev.stream/demo/)
- **Live Widgetbook:** [animal-crossing-ui.sazardev.stream/storybook](https://animal-crossing-ui.sazardev.stream/storybook/)
- **API reference:** [pub.dev/documentation/animal_crossing_ui](https://pub.dev/documentation/animal_crossing_ui/latest/)
- **Component catalog:** [doc/components/README.md](doc/components/README.md)
- **LLM guide:** [llms.txt](https://animal-crossing-ui.sazardev.stream/llms.txt)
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

This is an unofficial fan project inspired by Nintendo's Animal Crossing series. It is not
affiliated with or endorsed by Nintendo.
