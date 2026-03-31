#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[dotfiles] Installing from: $DOTFILES_DIR"

# --- .npmrc ---
ln -sf "$DOTFILES_DIR/.npmrc" "$HOME/.npmrc"
echo "[dotfiles] Linked .npmrc"

# --- .bunfig.toml ---
ln -sf "$DOTFILES_DIR/.bunfig.toml" "$HOME/.bunfig.toml"
echo "[dotfiles] Linked .bunfig.toml"

# --- uv.toml ---
mkdir -p "$HOME/.config/uv"
ln -sf "$DOTFILES_DIR/.config/uv/uv.toml" "$HOME/.config/uv/uv.toml"
echo "[dotfiles] Linked uv.toml"

echo "[dotfiles] Done."
