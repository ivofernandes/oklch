# Shared helpers for the publishing entry points. Source this file from Bash.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"

resolve_workspace() (
  cd "$ROOT"
  flutter pub get
)

validate_oklch_dart() (
  cd "$ROOT/packages/oklch_dart"
  dart format --output=none --set-exit-if-changed lib test
  dart test
)

validate_oklch() (
  cd "$ROOT/packages/oklch"
  dart format --output=none --set-exit-if-changed lib test
  flutter test
)

publish_oklch_dart() (
  cd "$ROOT/packages/oklch_dart"
  dart pub publish
)

publish_oklch() (
  cd "$ROOT/packages/oklch"
  dart pub publish
)
