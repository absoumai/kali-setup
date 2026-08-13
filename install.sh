#!/usr/bin/env bash
# Kali setup script — installs tools and links dotfiles.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/dotfiles"
LINK_TARGETS=(.zshrc .tmux.conf .vimrc .gitconfig.local)

echo "==> Updating package lists"
sudo apt update

echo "==> Installing packages from packages.txt"
if [ -f "$(dirname "${BASH_SOURCE[0]}")/packages.txt" ]; then
    xargs -a "$(dirname "${BASH_SOURCE[0]}")/packages.txt" sudo apt install -y
fi

echo "==> Linking dotfiles"
for f in "${LINK_TARGETS[@]}"; do
    src="$DOTFILES_DIR/$f"
    dest="$HOME/$f"
    if [ -f "$src" ]; then
        if [ -e "$dest" ] && [ ! -L "$dest" ]; then
            mv "$dest" "$dest.bak.$(date +%s)"
            echo "    backed up existing $dest"
        fi
        ln -sf "$src" "$dest"
        echo "    linked $f"
    fi
done

echo "==> Wiring up ~/.gitconfig.local includes"
if [ -f "$HOME/.gitconfig.local" ] && ! git config --global --get-all include.path | grep -q ".gitconfig.local"; then
    git config --global --add include.path "$HOME/.gitconfig.local"
fi

echo "==> Done. Restart your shell or run: source ~/.zshrc"
