#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d_%H%M%S)"

echo "Installing dotfiles from $DOTFILES_DIR"
echo "Any overwritten files will be backed up to $BACKUP_DIR"

backup_and_copy() {
    local src="$1"
    local dst="$2"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        mkdir -p "$BACKUP_DIR"
        local rel="${dst#$HOME/}"
        mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
        mv "$dst" "$BACKUP_DIR/$rel"
    fi
    mkdir -p "$(dirname "$dst")"
    cp -r "$src" "$dst"
}

# Home dotfiles
for f in .zshrc .p10k.zsh .zshenv .zprofile .bashrc .bash_profile .profile .gitconfig .editorconfig .fonts.conf .gtkrc-2.0-kde4; do
    if [ -f "$DOTFILES_DIR/$f" ]; then
        backup_and_copy "$DOTFILES_DIR/$f" "$HOME/$f"
    fi
done

# ~/.config directories
for d in "$DOTFILES_DIR/.config/"*; do
    name="$(basename "$d")"
    backup_and_copy "$d" "$HOME/.config/$name"
done

# Fonts (MesloLGS NF)
mkdir -p "$HOME/.fonts/m"
cp -f "$DOTFILES_DIR/fonts/m/"*.ttf "$HOME/.fonts/m/"
if command -v fc-cache >/dev/null 2>&1; then
    fc-cache -fv >/dev/null
fi

# Wallpaper (sway config references /usr/share/backgrounds/dom/desktop.jpg)
if [ -f "$DOTFILES_DIR/wallpapers/desktop.jpg" ]; then
    echo "Copying wallpaper to /usr/share/backgrounds/dom/desktop.jpg (may ask for sudo)..."
    sudo mkdir -p /usr/share/backgrounds/dom
    sudo cp "$DOTFILES_DIR/wallpapers/desktop.jpg" /usr/share/backgrounds/dom/desktop.jpg
fi

echo ""
echo "Done! Next steps:"
echo "  1. Install packages from packages/dnf-apps-and-dev.txt with dnf"
echo "  2. Install Oh My Zsh + Powerlevel10k (see README.md)"
echo "  3. Install BlexMono Nerd Font (see README.md)"
echo "  4. Check ~/.config/sway/config for Apple-specific output/input lines"
