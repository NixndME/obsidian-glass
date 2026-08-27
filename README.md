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

## Recommended terminal

All four Omarchy terminals (Alacritty, foot, kitty, Ghostty) are themed
here, but they're not equivalent: foot has no true smooth/animated
scrolling (whole-line jumps only, by design) and doesn't hot-reload theme
changes — you have to close and reopen foot windows after `theme set`.
Ghostty and kitty both render continuously and handle fractional trackpad
scroll deltas, so scrolling actually glides; both also pick up theme
changes live. **Ghostty is the recommended default** for this theme —
install with `omarchy pkg add ghostty`, then make it default via
`~/.config/xdg-terminals.list` (put `com.mitchellh.ghostty.desktop` above
`foot.desktop`).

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
  plus 80% terminal opacity. Ghostty's own `background-blur` setting isn't
  used: it's only functional on macOS/KDE Plasma, so on Hyprland the
  compositor blur from `hyprland.lua` is what actually blurs the terminal.
- `icons.theme` — `Yaru-blue`
- `backgrounds/` — two dark abstract wallpapers matching the palette:
  `1-obsidian-deep-field` (default) and `2-obsidian-glass-panes`
- `preview.png` — theme-switcher screenshot
- `zen/` — hand-written Zen Browser theming (see [Zen Browser](#zen-browser)
  below); not part of Omarchy's own pipeline

btop, Neovim (`aether.nvim`), VS Code/VSCodium/Cursor, Chromium/Chrome/
Edge/Brave (toolbar color only), Obsidian, Helix, Claude Code, gum, the
Hyprland screen-share picker, RGB keyboard, and GTK icon/color-scheme
(Nautilus etc.) all pick up the palette automatically from `colors.toml`
via Omarchy's built-in templates — no per-app file needed for those.

**Not covered by Omarchy, and not addressed here:** Qt apps (no qt5ct/
qt6ct integration in Omarchy) and non-Omarchy Electron apps (Discord,
Slack, etc.).

Monospace font (JetBrainsMono Nerd Font) is a system-wide Omarchy setting
(`omarchy font set`), not a per-theme one; this machine already has it set.
Omarchy has no per-theme UI/menu font — the shell's font is whatever
`org.gnome.desktop.interface font-name` (GTK) is set to system-wide.

## Zen Browser

Omarchy's theming pipeline has no Firefox/Zen hook at all — `zen/` fills
that gap by hand: a `userChrome.css`/`userContent.css` pair (tab bar, URL
bar, panels, context menus, sidebar, findbar, selection/scrollbar color)
plus the `user.js` pref that lets Zen load them. Not managed by Omarchy or
ZenMods. Flat, opaque chrome by design, matching this theme family's rule
that the compositor (Hyprland blur + opacity) is the only transparency
layer — browser chrome stays solid so page content keeps accurate color.

To apply it to a Zen profile:

```sh
PROFILE=~/.config/zen/<your-profile-dir>   # see ~/.config/zen/profiles.ini
mkdir -p "$PROFILE/chrome"
cp zen/userChrome.css zen/userContent.css "$PROFILE/chrome/"
grep -q legacyUserProfileCustomizations "$PROFILE/user.js" 2>/dev/null \
  || cat zen/user.js >> "$PROFILE/user.js"
```

Restart Zen — `userChrome.css`/`userContent.css` only load at browser
startup, so an already-running Zen window won't pick this up live.

## Reapply after editing

```sh
omarchy theme refresh   # regenerate all templated app configs
omarchy theme set obsidian-glass
```
