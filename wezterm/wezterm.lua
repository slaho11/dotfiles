-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- Create a configuration using the builder
local config = wezterm.config_builder()

-- Color scheme and font settings
config.color_scheme = "Atom"
config.font_size = 14
config.font = wezterm.font_with_fallback({
    "JetBrainsMono Nerd Font", -- Primary font (non-Mono variant)
    "Fira Code",               -- Fallback font
    "Noto Color Emoji",        -- Emoji support
  })

-- Automatically focus an inactive pane when the mouse pointer moves over it
-- default: false
config.pane_focus_follows_mouse = false

-- Increase scrollback size for better command history access
config.scrollback_lines = 25000

-- Tab bar customization
config.use_fancy_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true

-- Key bindings
local act = wezterm.action
config.keys = {
    -- Font size adjustments
    { mods = "CMD", key = "+", action = act.IncreaseFontSize },
    { mods = "CMD", key = "-", action = act.DecreaseFontSize },
    { mods = "CMD", key = "0", action = act.ResetFontSize },

    -- macOS specific bindings
    -- Move one word backward, equivalent to option + b
    -- Does not work in Vim
    { mods = "OPT", key = "LeftArrow", action = act{SendString="\x1bb"} },
    -- Move one word forward, equivalent to option + f
    { mods = "OPT", key = "RightArrow", action = act{SendString="\x1bf"} },
}

return config

