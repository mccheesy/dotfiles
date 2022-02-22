---------------------------
-- custom awesome theme --
---------------------------

local theme_assets = require("beautiful.theme_assets")
local xresources = require("beautiful.xresources")
local rnotification = require("ruled.notification")
local dpi = xresources.apply_dpi
local gfs = require("gears.filesystem")
local gcolor = require("gears").color

local theme = {}

theme.name = "custom"

local themes_path = gfs.get_xdg_data_home() .. "awesome/themes/"
local theme_path = themes_path .. "/" .. theme.name .. "/"

theme.wallpaper = theme_path .. "background.png"
theme.font_name = "Source Sans Pro"
theme.font = theme.font_name .. " 9"
theme.icon_theme = "/usr/share/icons/Pop"

theme.none = "#00000000"

theme.bg = "#282828"
theme.bg_normal = "#282828"
theme.bg_focus = "#504945"
theme.bg_dark = "#1d2021"
theme.bg_urgent = "#cc241d"
theme.bg_minimize = "#504945"

theme.fg = "#ebdbb2"
theme.fg_normal = "#ebdbb2"
theme.fg_focus = "#ebdbb2"
theme.fg_urgent = "#ebdbb2"
theme.fg_minimize = "#bdae93"
theme.fg_dark = "#fbf1c7"

theme.gap_single_client = true
theme.useless_gap = dpi(10)
theme.border_width = dpi(0)
theme.border_normal = "#504945"
theme.border_focus = "#504945"
theme.border_active = "#504945"
theme.border_marked = "#458588"

theme.bar_type = "floating"
theme.bg_bar = "#504945"
theme.fg_bar = "#458588"

theme.bg_systray = theme.bg_bar
theme.systray_icon_spacing = 10

-- There are other variable sets
-- overriding the custom one when
-- defined, the sets are:
-- taglist_[bg|fg]_[focus|urgent|occupied|empty|volatile]
-- tasklist_[bg|fg]_[focus|urgent]
-- titlebar_[bg|fg]_[normal|focus]
-- tooltip_[font|opacity|fg_color|bg_color|border_width|border_color]
-- mouse_finder_[color|timeout|animate_timeout|radius|factor]
-- prompt_[fg|bg|fg_cursor|bg_cursor|font]
-- hotkeys_[bg|fg|border_width|border_color|shape|opacity|modifiers_fg|label_bg|label_fg|group_margin|font|description_font]
theme.taglist_bg_focus = "#458588"
theme.taglist_fg_focus = "#ebdbb2"
theme.taglist_fg_empty = "#928374"
theme.tasklist_bg_focus = "#458588"
theme.tasklist_fg_focus = "#ebdbb2"
theme.tasklist_fg_empty = "#928374"

-- Generate taglist squares:
local taglist_square_size = dpi(0)
theme.taglist_squares_sel = theme_assets.taglist_squares_sel(taglist_square_size, theme.fg_normal)
theme.taglist_squares_unsel = theme_assets.taglist_squares_unsel(taglist_square_size, theme.fg_normal)

-- Control center
theme.control_center_button_bg = "#458588"
theme.control_center_button_bg_off = "#282828"
theme.control_center_mem_used = "#ebdbb2"
theme.control_center_cpu_active = "#ebdbb2"
theme.control_center_vol_slider_active = "#a89984"
theme.control_center_vol_slider_handle = "#a89984"
theme.control_center_bri_slider_active = "#d3869b"
theme.control_center_bri_slider_handle = "#d3869b"

-- Sidebar
theme.sidebar_music_progress_fg = "#458588"

-- Variables set for theming notifications:
-- notification_font
-- notification_[bg|fg]
-- notification_[width|height|margin]
-- notification_[border_color|border_width|shape|opacity]
theme.notification_bg = theme.bg_focus
theme.notification_fg = theme.fg_focus

-- Variables set for theming the menu:
-- menu_[bg|fg]_[normal|focus]
-- menu_[border_color|border_width]
theme.menu_height = dpi(20)
theme.menu_width = dpi(150)

theme.task_preview_widget_border_radius = 5
theme.task_preview_widget_bg = theme.bg_focus
theme.task_preview_widget_border_color = theme.bg_dark
theme.task_preview_widget_border_width = 1
theme.task_preview_widget_margin = 10

theme.tag_preview_widget_border_radius = 5
theme.tag_preview_widget_bg = theme.bg_focus
theme.tag_preview_widget_border_color = theme.bg_dark
theme.tag_preview_widget_border_width = 1
theme.tag_preview_widget_margin = 10

theme.tag_preview_client_opacity = 0.5
theme.tag_preview_client_border_radius = 0
theme.tag_preview_client_bg = theme.bg_normal
theme.tag_preview_client_border_color = theme.bg_dark
theme.tag_preview_client_border_width = 0

-- For tabbed only
theme.tabbed_spawn_in_tab = false

-- For tabbar in general
theme.tabbar_ontop = false
theme.tabbar_radius = 5
theme.tabbar_style = "default"
theme.tabbar_font = theme.font
theme.tabbar_size = 40
theme.tabbar_position = "top"
theme.tabbar_bg_normal = theme.bg_normal
theme.tabbar_fg_normal = theme.fg_normal
theme.tabbar_bg_focus = theme.bg_focus
theme.tabbar_fg_focus = theme.fg_focus
theme.tabbar_disable = false

theme.tabbar_color_close = theme.fg_normal
theme.tabbar_color_min = theme.fg_normal
theme.tabbar_color_float = theme.fg_normal

theme.window_switcher_widget_bg = theme.bg_dark
theme.window_switcher_widget_border_width = 0
theme.window_switcher_widget_border_radius = 5
theme.window_switcher_clients_spacing = 20
theme.window_switcher_client_icon_horizontal_spacing = 5
theme.window_switcher_client_width = 150
theme.window_switcher_client_height = 250
theme.window_switcher_client_margins = 10
theme.window_switcher_thumbnail_margins = 10
theme.window_switcher_name_margins = 10
theme.window_switcher_name_forced_width = 200
theme.window_switcher_name_normal_color = theme.fg_normal
theme.window_switcher_name_focus_color = "#89b482"
theme.window_switcher_icon_width = 40

theme.layout_centerwork = theme_path .. "layouts/centerwork.png"
theme.layout_floating = theme_path .. "layouts/floating.png"
theme.layout_magnifier16x9 = theme_path .. "layouts/magnifier16x9.png"

-- Set different colors for urgent notifications
rnotification.connect_signal("request:rules", function()
	rnotification.append_rule({
		rule = { urgency = "critical" },
		properties = { bg = "#cc241d", fg = "#ebdbb2", timeout = 0 },
	})
end)

return theme
