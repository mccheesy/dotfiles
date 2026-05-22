local wezterm = require 'wezterm'
local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.initial_cols = 120
config.initial_rows = 48

config.font = wezterm.font('M+1Code Nerd Font Mono', { weight = 'Regular' })
config.font_size = 18

local scheme = wezterm.get_builtin_color_schemes()['rose-pine']
scheme.selection_bg = '#e0def4'
scheme.selection_fg = '#191724'

config.color_schemes = {
	-- Override the builtin Rose Pine scheme with our modification.
	['rose-pine'] = scheme,
}
config.color_scheme = 'rose-pine'

config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true

config.default_cursor_style = 'SteadyBlock'

return config
