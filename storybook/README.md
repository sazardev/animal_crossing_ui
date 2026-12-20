# ACUI Storybook

Widgetbook catalog for the **Animal Crossing UI** Flutter package. It renders components and
hard-to-reach states in isolation with live knobs, ACUI theme presets, viewports, text scaling,
zoom and the widget inspector.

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
    storybook_addons.dart           # Viewport, Theme(ACUI), TextScale, Zoom, Inspector
    storybook_canvas.dart           # StoryCanvas / StorySection / StoryWrap / StoryCaption
    storybook_directories.dart      # Navigation tree by category
    stories/<domain>/               # Use cases grouped by component
test/
  storybook_app_test.dart           # Navigation smoke test + every use case at desktop/mobile
```

Previews are wrapped with `ACUIApp` and an `ACUITheme` `ThemeAddon`, so use cases only use ACUI
widgets and tokens. The Material dependency belongs to Widgetbook's workbench and is isolated from
the library package.

## Adding a story

1. Create or extend a `WidgetbookComponent` in `lib/src/stories/<domain>/`.
2. Read dynamic properties with `context.knobs` inside the use-case builder.
3. Wrap content with `StoryCanvas` and register the component in `storybook_directories.dart`.
4. Run `dart format lib test && flutter analyze --no-pub && flutter test --no-pub`.

## Build

```bash
flutter build web --release
```
