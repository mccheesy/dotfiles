pcall(require, "luarocks.loader")

local awful = require("awful")
local beautiful = require("beautiful")
local gfs = require("gears.filesystem")
local naughty = require("naughty")
local redshift = require("redshift")

require("awful.autofocus")

-- Override awesome.quit when we're using GNOME {{{
_awesome_quit = awesome.quit
awesome.quit = function()
	if os.getenv("DESKTOP_SESSION") == "awesome" then
		os.execute("/usr/bin/gnome-session-quit --logout --no-prompt")
	else
		_awesome_quit()
	end
end
-- }}}

-- this is deprecated starting in 4.4 {{{
for _, preset in pairs(naughty.config.presets) do
	preset.position = "top_middle"
	preset.margin = 20
end
-- }}}

-- Error handling {{{
naughty.connect_signal("request::display_error", function(message, startup)
	-- Check if awesome encountered an error during startup and fell back to
	-- another config (This code will only ever execute for the fallback config)
	naughty.notification({
		preset = naughty.config.presets.critical,
		title = "Oops, an error occurred" .. (startup and " during startup!" or "!"),
		message = message,
	})
end)
-- }}}

-- Themes define colours, icons, font and wallpapers.
_G.theme = "custom" -- Better approach, see: github.com/nuxshed/dotfiles
local themes_path = gfs.get_xdg_data_home() .. "awesome/themes/"
local theme_path = themes_path .. _G.theme
beautiful.init(theme_path .. "/theme.lua")

-- *gulp*
-- require("bling").module.window_swallowing.start()

-- Launch picom compositor for rofi transparency
awful.util.spawn("picom -b --config $HOME/.config/picom/picom.conf")

require("config")

require("ui.bar")
-- require("ui.titlebar." .. beautiful.titlebar)
require("ui.notifs")
-- require("ui.sidebar")
-- require("ui.action_center")
-- require("ui.theme_switcher")

redshift.redshift = "/usr/bin/redshift"
redshift.options = "-c ~/.config/redshift.conf"
redshift.init(0)

-- Init betterlockscreen and xautolock
awful.util.spawn("betterlockscreen -u " .. beautiful.wallpaper .. " --fx blur --blur 0.8")
awful.util.spawn('xautolock -time 15 -locker "betterlockscreen -l"')

-- vim:foldmethod=marker
