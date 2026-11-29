#!/bin/bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

resolve_workspace

# Validate both packages before starting the irreversible publication process.
validate_oklch_dart
validate_oklch

# The Dart dependency must be published before the Flutter wrapper.
publish_oklch_dart
publish_oklch
