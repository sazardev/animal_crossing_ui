# ACUI Storybook

Widgetbook catalog for the **Animal Crossing UI** Flutter package. It renders components and
hard-to-reach states in isolation with live knobs, ACUI theme presets, viewports, text scaling,
zoom and the widget inspector.

**Coverage:** 74 Widgetbook components (all 72 documented components plus `ACUIApp` and
`ACUIThemePresets`) and **146 use cases** across six categories: Actions & Inputs, Display,
Feedback & Overlays, Navigation & Pickers, Game · Island, and Foundations & Primitives.

## Run

```bash
cd storybook
flutter pub get
flutter run -d chrome   # or: flutter run -d linux
```

Requires Flutter `>=3.44.0` (Widgetbook `3.25.0`).

## Structure

```text
lib/
  main.dart                         # runApp(StorybookApp())
  src/
    storybook_app.dart              # Widgetbook shell and header
    storybook_addons.dart           # Viewport, 30 ACUI themes (15 presets × light/dark), TextScale, Zoom, Inspector
    storybook_canvas.dart           # StoryCanvas / StorySection / StoryWrap / StoryCaption
    storybook_icons.dart            # MaterialIcons glyph constants (no material.dart import)
    storybook_labels.dart           # Readable knob labels
    storybook_directories.dart      # Navigation tree by category
    stories/<domain>/               # Use cases grouped by component
test/
  storybook_app_test.dart           # Catalog coverage, desktop/mobile render, interaction flows
```

Previews are wrapped with `ACUIApp` and an `ACUITheme` `ThemeAddon`, so use cases only use ACUI
widgets and tokens. The Material dependency belongs to Widgetbook's workbench and is isolated from
the library package.

## Story conventions

- **Playground** — live knobs for the component's public props and callback readouts.
- **States / Gallery** — static coverage of variants, sizes, colors, disabled/loading/empty/error
  states and edge cases such as zero totals or out-of-range indices.
- **Modal / Types** — interactive overlay flows (`showACUIAlert`, `showACUIDialog`,
  `showACUIDrawer`, `showACUIMenu`, pickers, toast controller) and full layout collections
  (all 10 `ACUIScaffold` layouts, all loading styles, all weather conditions and seasons).

Each story renders inside `StoryCanvas`, stays responsive at `390×844` and `1440×900`, and is
exercised by the desktop/mobile render tests.

## Adding a story

1. Create or extend a `WidgetbookComponent` in `lib/src/stories/<domain>/`.
2. Read dynamic properties with `context.knobs` inside the use-case builder.
3. Wrap content with `StoryCanvas` and register the component in `storybook_directories.dart`.
4. Add a focused test when the story exposes new interaction logic.
5. Run `dart format lib test && flutter analyze --no-pub && flutter test --no-pub`.

## Build

```bash
flutter build web --release
```
