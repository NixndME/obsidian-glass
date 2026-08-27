-- Obsidian Glass: border colors + the glassmorphism decoration settings
-- (blur, active/inactive window opacity) that define this theme. Loaded
-- last by omarchy.lua's `require_optional.module("omarchy.current.theme.hyprland")`,
-- so these values win over ~/.config/hypr/looknfeel.lua while this theme
-- is active.

local active_border_color = { colors = { "#58a6ff", "#79c0ff" }, angle = 45 }
local inactive_border_color = "rgba(30363dcc)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      new_optimizations = true,
    },
  },
})

o.window({ tag = "default-opacity" }, { opacity = "0.90 0.85" })
