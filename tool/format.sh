#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

TARGETS=(lib test example/lib)
if [[ -d example/test ]]; then
  TARGETS+=(example/test)
fi
if [[ -d storybook/lib ]]; then
  TARGETS+=(storybook/lib)
fi
if [[ -d storybook/test ]]; then
  TARGETS+=(storybook/test)
fi

if [[ "${1:-}" == "--check" ]]; then
  dart format --output=none --set-exit-if-changed "${TARGETS[@]}"
else
  dart format "${TARGETS[@]}" "$@"
fi
