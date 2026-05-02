#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/godot-env.sh"

"$GODOT_BIN" --headless --path "$PROJECT_DIR_WIN" -s res://tests/test_runner.gd
