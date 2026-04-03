#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing dotfiles from $DOTFILES"

# ── Neovim ───────────────────────────────────────────────────────────────────
if [ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
  echo "  Backing up existing nvim config -> ~/.config/nvim.bak"
  mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak"
fi

mkdir -p "$HOME/.config"
ln -sf "$DOTFILES/nvim" "$HOME/.config/nvim"
echo "  ✓ nvim -> $DOTFILES/nvim"

# ── Подсказки по зависимостям ─────────────────────────────────────────────────
echo ""
echo "==> Нужные зависимости (установи если нет):"
echo "  Rust:    curl https://sh.rustup.rs -sSf | sh"
echo "           rustup component add rust-analyzer"
echo "  Haskell: curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh"
echo "           ghcup install hls"
echo "  C:       clangd установится автоматически через Mason при первом запуске nvim"
echo "  Утилиты: git, make, ripgrep (для telescope live_grep)"
echo ""
echo "==> Готово! Запусти nvim — lazy.nvim установит плагины автоматически."
