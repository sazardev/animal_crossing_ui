# Contributing to Animal Crossing UI

First of all, thank you for being here! Animal Crossing UI is a community project and every
contribution — a bug report, a theme tweak, a new widget, or a docs fix — helps the island grow.

Please read this guide and [PHILOSOPHY.md](PHILOSOPHY.md) before getting started. By participating,
you agree to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to Contribute

- **Report bugs** using the bug report issue template.
- **Suggest features or components** using the feature request template, or start a
  [Discussion](https://github.com/sazardev/animal_crossing_ui/discussions) for early ideas.
- **Improve documentation** — README, dartdoc comments, examples, or typo fixes.
- **Design themes and components** that fit the warm, flat and friendly ACUI aesthetic.
- **Add tests** or improve the example app.
- **Review pull requests** and help other contributors.

## Development Setup

**Requirements:** Flutter with Dart SDK `^3.10.0` (the package targets `sdk: ^3.10.0`).

```bash
git clone https://github.com/sazardev/animal_crossing_ui.git
cd animal_crossing_ui
flutter pub get
(cd example && flutter pub get)
(cd storybook && flutter pub get)

# Install versioned git hooks (pre-commit / pre-push)
bash tool/install-hooks.sh

# Run the checks (same ones CI/hooks run)
dart format --output=none --set-exit-if-changed lib test example/lib storybook/lib storybook/test
flutter analyze
bash tool/check.sh

# Run the example app
cd example
flutter pub get
flutter run

# Run the Widgetbook storybook
cd ../storybook
flutter pub get
flutter run -d chrome
```

The example app and the Widgetbook catalog include Linux and web platform folders out of the box.

## Project Structure

```text
lib/
  animal_crossing_ui.dart          # Public API barrel file
  src/
    core/                          # ACUIApp, ACUITheme
    theme/                         # Tokens, palette, theme data and presets
    widgets/<component>/           # One folder per component
    utils/                         # Responsive, layouts, validators, transitions
example/                           # Interactive showcase app
storybook/                         # Widgetbook catalog (stories, addons and knobs)
website/                           # Showcase site source + build script (Cloudflare)
bin/                               # `setup_agent` CLI entrypoint
.opencode/                         # ACUI skill, designer subagent and screen command
screenshots/                       # Real screenshots used on pub.dev and README
doc/components/                   # Markdown component catalog (props, examples, a11y)
test/                              # Widget and unit tests
assets/                            # README banner and repository assets
PHILOSOPHY.md                      # Design language guide
```

## Design Guidelines

Animal Crossing UI is a standalone design language, not a Material or Cupertino skin.

- **No Material or Cupertino imports in `lib/`** — build from Flutter primitives.
- **Use the tokens** — colors from `ACUITheme.of(context)` / the island palette, spacing from
  `ACUISpacing`, radii from `ACUIBorderRadius`, typography from `ACUITextStyles`.
- **Flat with soft depth cues** — clean surfaces, subtle borders, gentle layered depth; no glossy
  gradients or heavy shadows.
- **Rounded and warm** — generous radii, friendly colors, comfortable paddings.
- **Support light and dark** — every color decision should work in both brightnesses.
- **Accessible** — visible focus rings, readable contrast, meaningful semantics, and keyboard support.
- **Keep dependencies minimal** — discuss new runtime dependencies in an issue first. Widgetbook is a
  development tool isolated in `storybook/`; `lib/` stays Material/Cupertino-free.

See [PHILOSOPHY.md](PHILOSOPHY.md) for the full reference.

## Adding a Component

1. Create `lib/src/widgets/<component_name>/acui_<component_name>.dart`.
2. Build it from Flutter primitives using the current theme tokens.
3. Export it from `lib/animal_crossing_ui.dart` (alphabetical/grouped with related widgets).
4. Document the public API with dartdoc comments and at least one usage example, and add an entry
   to the Markdown catalog in `doc/components/` (plus the index in `doc/components/README.md`).
5. Add widget tests under `test/` covering the main states and interactions.
6. Demo it in the example app under `example/lib/pages/`.
7. Add or update its Widgetbook story under `storybook/lib/src/stories/` (playground, states or
   gallery) and register the component in `storybook/lib/src/storybook_directories.dart`.

## Coding Standards

- Run `dart format` before committing. Formatting is checked in CI.
- `flutter analyze` must pass with zero issues. The project uses `very_good_analysis` (plus
  `flutter_lints`) as configured in `analysis_options.yaml`; see `STACK.md` for the exact rules.
- Follow the naming and structure of the surrounding code. Public API classes use the `ACUI` prefix.
- Keep pull requests focused: one feature or fix per PR makes review much faster.
- Add or update tests for behavior changes.

## Commit Messages

We follow [Conventional Commits](https://www.conventionalcommits.org/):

```text
feat: add ACUIWeatherCard component
fix: correct focus ring color in dark mode
docs: clarify custom theme example
test: cover dialog dismissal
chore: update example app dependencies
```

Useful types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `ci`.
Add `!` or a `BREAKING CHANGE:` footer for breaking changes.

## Pull Request Process

1. Open an issue first for large changes or new public APIs so the design can be discussed.
2. Fork the repository and create a branch from `master` (for example `feat/weather-card`).
3. Make your changes, add tests, and update docs/example where relevant.
4. Fill in the pull request template, including screenshots or recordings for UI changes.
5. Make sure CI is green — formatting, analysis, and tests must all pass.
6. A maintainer will review. Please be patient and open to feedback; small iterations are normal.

By submitting a pull request, you agree that your contribution is licensed under the project's
[MIT License](LICENSE).

## Reporting Security Issues

Please do **not** open public issues for security vulnerabilities. Follow [SECURITY.md](SECURITY.md)
instead.

## Maintainer Release Checklist

1. Land user-facing changes as Conventional Commits (`feat:`, `fix:`, `perf:`, `refactor:`…).
2. Bump the version in `pubspec.yaml` and refresh lockfiles with `flutter pub get` (root,
   `example/` and `storybook/`).
3. Generate the release notes from commits and update [CHANGELOG.md](CHANGELOG.md):
   `dart tool/changelog.dart release X.Y.Z --write` (review the generated section and enrich it
   when useful).
4. Run `bash tool/check.sh` and `flutter pub publish --dry-run`.
5. Commit with `chore: release vX.Y.Z`, tag `vX.Y.Z`, and push `master` and the tag.
   Pushing the tag runs `.github/workflows/release.yml`, which regenerates the GitHub Release
   notes from commits since the previous tag.
6. Publish with `flutter pub publish`.

Thank you for helping make Animal Crossing UI warmer and better for everyone!
