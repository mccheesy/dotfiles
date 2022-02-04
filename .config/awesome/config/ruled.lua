local awful = require("awful")
local beautiful = require("beautiful")
local ruled = require("ruled")

-- Rules to apply to new clients {{{
ruled.client.connect_signal("request::rules", function()
	-- All clients will match this rule.
	ruled.client.append_rule({
		id = "global",
		rule = {},
		properties = {
			border_width = beautiful.border_width,
			border_color = beautiful.border_normal,
			focus = awful.client.focus.filter,
			raise = true,
			keys = clientkeys,
			buttons = clientbuttons,
			screen = awful.screen.preferred,
			placement = awful.placement.under_mouse + awful.placement.no_overlap + awful.placement.no_offscreen,
		},
	})

	-- Floating clients.
	ruled.client.append_rule({
		id = "floating",
		rule_any = {
			instance = { "copyq", "pinentry" },
			class = {
				"Arandr",
				"Authenticator",
				"Blueman-manager",
                "Gedit",
				"Gnome-calculator",
				"Gnome-control-center",
				"Gnome-tweaks",
				"Gpick",
				"Lxappearance",
				"Sxiv",
				"Wpa_gui",
				"veromix",
				"Xfce4-appearance-settings",
				"xtightvncviewer",
			},
			name = {
				"Event Tester", -- xev.
			},
			role = {
				"pop-up", -- e.g. Google Chrome's (detached) Developer Tools.
			},
		},
		properties = { floating = true, placement = awful.placement.centered },
	})

    -- Pop dialogs under the mouse
	ruled.client.append_rule({
		id = "dialog",
		rule_any = {
			type = {
				"dialog", -- e.g. file chooser, confirmation dialogs, etc
			},
		},
		properties = {
			floating = true,
			ontop = true,
		},
		callback = function(c)
			awful.placement.under_mouse(c, nil)
		end,
	})

	-- Zoom needs to be ontop all the time
	ruled.client.append_rule({
		id = "zoom",
		rule_any = {
			class = { "zoom" },
		},
		properties = {
			floating = true,
			ontop = true,
		},
	})

	-- Add titlebars to normal clients and dialogs
	ruled.client.append_rule({
		id = "titlebars",
		rule_any = {
			type = { "normal", "dialog" },
		},
		properties = { titlebars_enabled = false },
	})
end)
-- }}}

-- Rules to apply to notifications {{{
ruled.notification.connect_signal("request:rules", function()
	-- All notifications will match this rule
	ruled.notification.append_rule({
		rule = {},
		properties = {
			screen = awful.screen.preferred,
			implicit_timeout = 5,
		},
	})

	ruled.notification.append_rule({
		rule = { urgency = "critical" },
		properties = { bg = "#ff0000", fg = "#ffffff", timeout = 0 },
	})

	ruled.notification.append_rule({
		rule = { appname = "Solaar" },
		properties = { ignore = true },
	})
end)
-- }}}

-- vim:foldmethod=marker
