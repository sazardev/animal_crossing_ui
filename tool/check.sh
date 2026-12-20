#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

step() { printf '\n==> %s\n' "$1"; }

step "Format check"
tool/format.sh --check

step "Analyze package"
flutter analyze --no-pub

step "Analyze example"
(cd example && flutter analyze --no-pub)

step "Analyze storybook"
(cd storybook && flutter analyze --no-pub)

step "Analyze sound package"
(cd packages/animal_crossing_ui_sounds && flutter analyze --no-pub)

step "Run widget and unit tests"
mapfile -t TEST_FILES < <(find test -maxdepth 1 -name '*_test.dart' ! -name '_visual_audit_test.dart' | sort)
if ((${#TEST_FILES[@]} > 0)); then
  flutter test --no-pub "${TEST_FILES[@]}"
else
  echo "No test files found."
fi

step "Run storybook tests"
(cd storybook && flutter test --no-pub)

step "Run sound package tests"
(cd packages/animal_crossing_ui_sounds && flutter test --no-pub)

step "Security scan"
tool/security_scan.sh

step "File budgets"
tool/file_budget.sh

printf '\n✓ Full quality gate passed.\n'
