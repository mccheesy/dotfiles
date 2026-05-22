local wezterm = require 'wezterm'
local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.font = wezterm.font 'Intonemono Nerd Font Mono'
config.color_scheme = 'rose-pine'

config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true

config.window_background_opacity = 0.7
config.default_cursor_style = 'SteadyBlock'

return config
