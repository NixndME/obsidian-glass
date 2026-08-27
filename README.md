# Obsidian Glass

A GitHub-Dark-derived [Omarchy](https://omarchy.org/) theme built around
glassmorphism: heavy compositor blur, translucent windows, a translucent
bar/menu/lock stack, and 80% terminal opacity, all over a deep blue-black
(`#0d1117`) canvas with a cool blue accent (`#58a6ff`).

## Installation

On a fresh Omarchy system:

```sh
omarchy theme install https://github.com/NixndME/obsidian-glass
omarchy theme set obsidian-glass
```

`omarchy theme install` clones this repo straight into
`~/.config/omarchy/themes/obsidian-glass`. Equivalently, you can clone it
yourself:

```sh
git clone https://github.com/NixndME/obsidian-glass.git \
  ~/.config/omarchy/themes/obsidian-glass
omarchy theme set obsidian-glass
```

After `theme set`, obsidian-glass should also show up as a screenshot tile
in Omarchy's theme switcher (`Super+Ctrl+Space` by default, or whatever
you've bound it to).

**Note on blur/opacity:** `hyprland.lua` in this theme only wins if your
own `~/.config/hypr/looknfeel.lua` doesn't *also* set `decoration.blur` or
the `default-opacity` window rule — that personal file is loaded after
every theme's `hyprland.lua`, so any key it sets always overrides the
theme's value. A stock, unedited Omarchy install has no such override, so
the theme's blur (size 6, 3 passes) and opacity (0.90/0.85) apply
automatically. If you've customized `looknfeel.lua` yourself, check it for
conflicting `decoration.blur` / `default-opacity` settings.

## Contents

- `colors.toml` — the palette every templated app (btop, Neovim, VS Code,
  Chromium, etc.) derives from
- `hyprland.lua` — border colors + `decoration.blur` (size 6, 3 passes,
  `new_optimizations`) + window opacity (0.90 active / 0.85 inactive).
  Auto-applied on `omarchy theme set obsidian-glass` (loaded last by
  `omarchy.lua`, so it wins over `~/.config/hypr/looknfeel.lua`).
- `shell.toml` — bar (60% opaque), lock screen, launcher, popups,
  notifications. This build of Omarchy renders the bar through the
  Quickshell-based Omarchy shell rather than waybar, so this file is the
  waybar-equivalent transparency layer.
- `alacritty.toml` / `foot.ini` / `kitty.conf` / `ghostty.conf` — palette
  plus 80% terminal opacity (`ghostty.conf` also sets a 20px compositor
  blur radius, its own take on window blur).
- `icons.theme` — `Yaru-blue`
- `backgrounds/` — two dark abstract wallpapers matching the palette:
  `1-obsidian-deep-field` (default) and `2-obsidian-glass-panes`
- `preview.png` — theme-switcher screenshot

btop, Neovim (`aether.nvim`), VS Code/VSCodium/Cursor, Chromium, and the
lock/menu/notification surfaces all pick up the palette automatically from
`colors.toml` via Omarchy's built-in templates — no per-app file needed for
those.

Monospace font (JetBrainsMono Nerd Font) is a system-wide Omarchy setting
(`omarchy font set`), not a per-theme one; this machine already has it set.
Omarchy has no per-theme UI/menu font — the shell's font is whatever
`org.gnome.desktop.interface font-name` (GTK) is set to system-wide.

## Reapply after editing

```sh
omarchy theme refresh   # regenerate all templated app configs
omarchy theme set obsidian-glass
```
