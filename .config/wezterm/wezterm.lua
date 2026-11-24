local wezterm = require 'wezterm'
local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.font = wezterm.font 'Anka/Coder'
config.font_size = 15
config.color_scheme = 'rose-pine'
config.colors = {
  selection_bg = '#c4a7e7',
  selection_fg = '#191724',
}

config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true

config.default_cursor_style = 'SteadyBlock'

wezterm.on("inc-font-size", function(window, pane)
  window:set_config_overrides({ font_size = window:effective_config().font_size + 1 })
end)
wezterm.on("dec-font-size", function(window, pane)
  window:set_config_overrides({ font_size = window:effective_config().font_size - 1 })
end)

return config
