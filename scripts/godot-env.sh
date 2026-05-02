#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -z "${GODOT_BIN:-}" ]]; then
  candidates=(
    "/mnt/c/Users/chjiv/Desktop/Godot_v4.4.1-stable_win64.exe"
    "/mnt/c/Program Files/Godot/Godot.exe"
  )

  for candidate in "${candidates[@]}"; do
    if [[ -x "$candidate" ]]; then
      GODOT_BIN="$candidate"
      break
    fi
  done
fi

if [[ -z "${GODOT_BIN:-}" || ! -x "$GODOT_BIN" ]]; then
  cat >&2 <<'EOF'
Could not find Godot.

Set GODOT_BIN to your Windows Godot executable, for example:
  GODOT_BIN="/mnt/c/Users/chjiv/Desktop/Godot_v4.4.1-stable_win64.exe" ./scripts/run-tests.sh
EOF
  exit 1
fi

PROJECT_DIR_WIN="$(wslpath -w "$PROJECT_DIR")"

export GODOT_BIN
export PROJECT_DIR
export PROJECT_DIR_WIN
