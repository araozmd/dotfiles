# Config files for any Linux/Unix based system

## OS Information

This configuration is mainly for Arch Linux, but it should work on any 
Linux/Unix based system.

## Arch Linux Installation

1. Download the latest Arch Linux ISO from the [official website](https://www.archlinux.org/download/).
2. Create a bootable USB drive using [Rufus](https://rufus.ie/) or [Balena Etcher](https://www.balena.io/etcher/).
3. Boot into the live environment.
4. Follow the [official installation guide](https://wiki.archlinux.org/title/Installation_guide#Installation).

## Apps and Packages

1. [Xorg](https://www.x.org/wiki/) for the display server.
2. [Qtile](http://www.qtile.org/) for the window manager.
3. [kitty](https://sw.kovidgoyal.net/kitty/) and [Alacritty](https://alacritty.org/) for the terminal emulator.
4. [Zsh](https://www.zsh.org/) with [Oh My Zsh](https://ohmyz.sh/) for the shell.
5. [Neovim](https://neovim.io/) for the text editor with Omarchy/LazyVim.
6. [Yazi](https://github.com/sxyazi/yazi) for a powerful terminal file manager.
7. [gtk](https://www.gtk.org/) for the GUI toolkit.
8. [Deadd Notification Center](https://github.com/phuhl/linux_notification_center) for the notification center.
9. [Herdr](https://herdr.dev/) for terminal workspaces on Omarchy.

## Configuring Dotfiles

### Prerequisites

First, install GNU Stow, which is a symlink farm manager that creates symbolic links from your dotfiles to their target locations.

**Arch Linux:**
```bash
sudo pacman -S stow
```

**MacOS:**
```bash
brew install stow
```

**Ubuntu/Debian:**
```bash
sudo apt install stow
```

### Installation Guide

**Important:** For stow to work correctly, you need to clone this repository to your home directory (`$HOME`) or a subdirectory of it.

1. **Clone the repository to your home directory:**
   ```bash
   cd ~
   git clone https://github.com/araozmd/dotfiles
   cd dotfiles
   ```

2. **Install configurations using stow:**
   
   Each directory in this repository represents a different application configuration. Use stow to create symbolic links:

   ```bash
   # Essential configurations
   stow --no-folding -t "$HOME" nvim # Omarchy/LazyVim (see below)
   stow qtile       # Qtile window manager
   stow alacritty   # Alacritty terminal emulator
   stow tmux        # Terminal multiplexer
   
   # Optional configurations
   stow --no-folding -t "$HOME" herdr # Herdr (see migration steps below)
   stow kitty       # Alternative terminal emulator
   stow yazi        # Terminal file manager
   stow deadd       # Notification center
   stow gtk2 gtk3   # GTK themes
   stow xconfig     # X11 configuration
   ```

3. **Verify installation:**
   ```bash
   # Check if symlinks were created correctly
   ls -la ~/.config/nvim
   ls -la ~/.config/qtile
   ```

## Herdr Configuration

The `herdr` Stow package provides `~/.config/herdr/config.toml`, based on the
Omarchy configuration with custom split and navigation bindings. Install Herdr
and GNU Stow before linking it. Run these commands from the repository root.

If you already have a Herdr configuration, back up the conflicting file first:

```bash
if [ -e "$HOME/.config/herdr/config.toml" ] || [ -L "$HOME/.config/herdr/config.toml" ]; then
  mv "$HOME/.config/herdr/config.toml" "$HOME/.config/herdr/config.toml.bak.$(date +%s)"
fi
stow -n -v --no-folding -t "$HOME" herdr
stow --no-folding -t "$HOME" herdr
herdr config check
```

Use `--no-folding` to link the config file individually: Herdr also writes session
state, logs, and sockets in this directory, which should stay outside the repository.
For an already running Herdr server, apply the configuration with
`herdr server reload-config`; otherwise launch `herdr`.

**Prefix** means press `Ctrl+Space`, release, then press the next key.

| Action | Shortcut |
| --- | --- |
| Split vertically | Prefix → `\|` or `v`; also `Alt+Shift+Enter` |
| Split horizontally | Prefix → `-`; also `Alt+Enter` |
| Navigate left/down/up/right | `Ctrl+Alt+h/j/k/l` (no prefix) |
| Resize left/down/up/right | `Ctrl+Alt+Shift+Arrow` |
| Close pane | Prefix → `x`; also `Alt+Esc` |
| Zoom pane | Prefix → `z` |
| Previous focused pane | Prefix → `;` |
| New tab | Prefix → `c` |
| Close tab | Prefix → `Shift+x` |
| Previous/next tab | `Alt+Left/Right` |
| Select tab | Prefix → `1`–`9`; also `Alt+1`–`9` |
| Help | Prefix → `?` |
| Reload configuration | Prefix → `q` |

Plain `Ctrl+h/j/k/l` remains available for Neovim's own split navigation.
New panes and tabs follow the current working directory. The inherited Omarchy
setting `confirm_close = false` closes panes and tabs without a confirmation prompt.

To remove the Stow links:

```bash
stow -D --no-folding -t "$HOME" herdr
```

## Neovim Configuration

This package mirrors the working Omarchy/LazyVim setup. It preserves Omarchy's
remote clipboard support, theme hot-reloading, Neo-tree, and the current local
preferences: absolute line numbers and automatic formatting disabled.
The previous custom plugin configuration is available in Git history.

- `lua/config/`: options, keymaps, startup, and clipboard integration.
- `lua/plugins/`: LazyVim plugin specifications and Omarchy integrations.
- `plugin/after/`: transparency settings.
- `lazy-lock.json`: plugin versions copied from the working setup.

### Installation on Omarchy

Back up an existing `~/.config/nvim` directory before linking. Run from the
repository root:

```bash
if [ -e "$HOME/.config/nvim" ] || [ -L "$HOME/.config/nvim" ]; then
  mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak.$(date +%s)"
fi
mkdir -p "$HOME/.config/nvim/lua/plugins"
ln -s ../../../../.local/state/omarchy/current/theme/neovim.lua "$HOME/.config/nvim/lua/plugins/theme.lua"
stow -n -v --no-folding -t "$HOME" nvim
stow --no-folding -t "$HOME" nvim
```

The `theme.lua` symlink remains managed locally by Omarchy and is deliberately
excluded from the package. It follows Omarchy's current theme. Use `--no-folding`
to keep configuration directories local while Stow links individual files.
This setup expects Omarchy's theme state to exist on the target machine.

Restart Neovim after linking and run `:checkhealth` for environment diagnostics.
Changes to linked files are reflected in this repository; review the Git diff
following Omarchy updates or theme changes. A Stow link does not automatically
merge future Omarchy configuration updates.

### Key Bindings Quick Reference

In normal mode, the leader key is `Space`:

| Action | Shortcut |
| --- | --- |
| Split right | `Space` → `\|` |
| Split below | `Space` → `-` |
| Navigate left/down/up/right | `Ctrl+h/j/k/l` |
| Close split | `Space` → `w` → `d` |
| Find files | `Space` → `f` → `f` |

Herdr uses `Ctrl+Alt+h/j/k/l` for its terminal panes, so editor navigation
remains available inside Neovim.

### Managing Configurations

**Install a specific configuration:**
```bash
stow <package-name>
```

**Remove a configuration:**
```bash
stow -D <package-name>
```

**Reinstall a configuration:**
```bash
stow -R <package-name>
```

**Install all configurations at once:**
```bash
stow --no-folding -t "$HOME" */
```

### Troubleshooting

If you encounter conflicts, stow will warn you. Common solutions:

1. **Remove existing config files:**
   ```bash
   rm ~/.config/nvim/init.lua  # Remove conflicting file
   stow nvim                   # Then stow again
   ```

2. **Use the adopt flag to incorporate existing files:**
   ```bash
   stow --adopt nvim  # Moves existing files into the stow directory
   ```

### Directory Structure

This repository uses the following structure that mirrors your home directory:
```
dotfiles/
├── nvim/.config/nvim/           # → ~/.config/nvim/
├── qtile/.config/qtile/         # → ~/.config/qtile/
├── alacritty/.config/alacritty/ # → ~/.config/alacritty/
├── tmux/.tmux.conf              # → ~/.tmux.conf
├── herdr/.config/herdr/config.toml # → ~/.config/herdr/config.toml
└── ...
```
