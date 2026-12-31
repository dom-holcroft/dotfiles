# Dotfiles (Fedora / SwayFX / Kanagawa)

Collated from your Fedora Asahi setup so you can quickly bootstrap another Linux machine (e.g. dual-boot Fedora).

## What's Included

- **Window manager & bar**: `.config/sway` (`config`, `kb_backlight.sh`, `sway-snap`), `.config/waybar` (`config`, `style.css`, `sysinfo.sh`), `.config/rofi` (`config.rasi`)
- **Terminal & tools**: `.config/kitty` (`kitty.conf`, `current-theme.conf`), `.config/nvim`, `.config/yazi` (incl. `kanagawa.yazi` flavor & `full-border.yazi`), `.config/btop`, `.config/neofetch`
- **Theming & audio**: `.config/gtk-3.0`, `.config/gtk-4.0`, `.config/qt5ct`, `.config/pipewire`, `.gtkrc-2.0-kde4`
- **Shell & git**: `.zshrc` (Spotify credentials redacted!), `.p10k.zsh`, `.zshenv`, `.zprofile`, `.bashrc`, `.bash_profile`, `.profile`, `.gitconfig`, `.editorconfig`, `.fonts.conf`
- **Fonts**: `fonts/m/MesloLGS_NF_*.ttf` (Powerlevel10k font). *`BlexMono Nerd Font` (used by kitty/qt5ct, 107MB) is excluded from git to keep the repo small — `install.sh` downloads it from Nerd Fonts releases or you can install it manually.*
- **Wallpaper**: `wallpapers/desktop.jpg`
- **Custom SwayFX**: `swayfx/0001-feat-add-per-output-notch_height-support-for-fullscr.patch` + `BASE_COMMIT` (your `notch-fix` branch commit `72230838` on top of `WillPower3309/swayfx` `master` `10373646`).
- **Package lists**: `packages/dnf-apps-and-dev.txt` (88 non-Asahi apps/dev packages) and `packages/dnf-all-userinstalled.txt` (full export).

## Quick Start on the New Machine

```bash
git clone https://github.com/dom-holcroft/dotfiles.git
cd dotfiles
./install.sh
```

Or do the steps manually:

### 1. Install packages with `dnf`
Review `packages/dnf-apps-and-dev.txt` first (some repos like RPM Fusion, Docker CE, VSCodium, and SwayFX COPR need enabling first), then:
```bash
sudo dnf install $(grep -vE '^(swayfx|codium|containerd\.io|docker-.*|steam|gamescope)$' packages/dnf-apps-and-dev.txt)
```
To install SwayFX from COPR (if the other machine doesn't have a notch):
```bash
sudo dnf copr enable swayfx/swayfx
sudo dnf install swayfx
```

### 2. Copy dotfiles, fonts, and wallpaper
`./install.sh` backs up any existing files to `~/.dotfiles-backup-<timestamp>` and copies everything into place, then runs `fc-cache -fv`.

### 3. Install Oh My Zsh + Powerlevel10k
```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
```

### 4. Install BlexMono Nerd Font (107MB, not committed)
Download `IBMPlexMono.tar.xz` from [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases/latest) and extract into `/usr/local/share/fonts/blexmononerd/` (or `~/.local/share/fonts/blexmononerd/`), then run `fc-cache -fv`.

### 5. (Optional) Build your custom SwayFX (`notch-fix`)
Only needed if the other machine has a notch! Either clone your fork (once pushed) or apply the saved patch:
```bash
git clone https://github.com/WillPower3309/swayfx.git
cd swayfx
git checkout $(cat /path/to/dotfiles/swayfx/BASE_COMMIT)
git checkout -b notch-fix
git am /path/to/dotfiles/swayfx/*.patch
meson setup build
ninja -C build
sudo ninja -C build install
```

## Hardware-Specific Lines to Tweak on the Other Computer

In `.config/sway/config`:
- `output "eDP-1" scale 2 notch_height 32` — remove `notch_height 32` (and adjust `scale`) if using stock swayfx or a non-Mac laptop.
- `input "1452:834:Apple_SPI_Keyboard"` / `Apple_SPI_Trackpad` — replace with your new machine's keyboard/trackpad IDs (`swaymsg -t get_inputs`).
- `kb_backlight.sh` — assumes `brightnessctl --device=kbd_backlight`.

In `.zshrc`:
- Re-add your `SPOTIFY_ID` and `SPOTIFY_SECRET` locally if you still use `gspt`.
- Update any `/home/dominic` paths if your username differs on the new machine.
