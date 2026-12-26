#!/usr/bin/env bash
# Builds the static showcase site into website/dist, including the live
# example app (/demo/) and the Widgetbook storybook (/storybook/).
#
# Usage:
#   bash website/build.sh                # full build (Flutter Web + site)
#   bash website/build.sh --skip-flutter # copy site source only (fast preview)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/website/src"
DIST="$ROOT/website/dist"

rm -rf "$DIST"
mkdir -p "$DIST"
cp -R "$SRC"/. "$DIST"/

mkdir -p "$DIST/skills/animal-crossing-ui"
cp "$ROOT/.opencode/skills/animal-crossing-ui/SKILL.md" \
  "$DIST/skills/animal-crossing-ui/SKILL.md"

if [[ "${1:-}" != "--skip-flutter" ]]; then
  echo "==> Building example app for /demo/"
  (cd "$ROOT/example" && flutter build web --release --no-wasm-dry-run --base-href /demo/ >/dev/null)
  mkdir -p "$DIST/demo"
  cp -R "$ROOT/example/build/web"/. "$DIST/demo"/

  echo "==> Building storybook for /storybook/"
  (cd "$ROOT/storybook" && flutter build web --release --no-wasm-dry-run --base-href /storybook/ >/dev/null)
  mkdir -p "$DIST/storybook"
  cp -R "$ROOT/storybook/build/web"/. "$DIST/storybook"/
fi

echo "Website built into $DIST"
