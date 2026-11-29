#!/bin/bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

resolve_workspace
validate_oklch_dart
publish_oklch_dart
