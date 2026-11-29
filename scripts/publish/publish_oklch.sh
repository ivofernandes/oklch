#!/bin/bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

# The required oklch_dart version must already be available on pub.dev.
resolve_workspace
validate_oklch
publish_oklch
