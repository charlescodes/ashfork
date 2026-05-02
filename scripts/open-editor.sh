#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/godot-env.sh"

"$GODOT_BIN" --path "$PROJECT_DIR_WIN"
