#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="${TMP_DIR:-/tmp}"

CLONE_DIR="$TMP_DIR/nvim-web-devicons"

if [ -d "$CLONE_DIR" ]; then
  echo "Updating nvim-web-devicons..."
  git -C "$CLONE_DIR" pull --ff-only
else
  echo "Cloning nvim-web-devicons..."
  git clone --depth 1 https://github.com/nvim-tree/nvim-web-devicons.git "$CLONE_DIR"
fi

echo "Generating icons..."
make -C "$SCRIPT_DIR" LUA_SRC_DIR="$CLONE_DIR/lua/nvim-web-devicons/default/"

echo "Verifying build..."
go build "$SCRIPT_DIR/..."

echo "Done. Run 'git diff' to see what changed."
