local awful = require("awful")
local beautiful = require("beautiful")
local gears = require("gears")
local wibox = require("wibox")
local volume_widget = require("awesome-wm-widgets.volume-widget.volume")
local calendar_widget = require("awesome-wm-widgets.calendar-widget.calendar")

local calendar = calendar_widget({
	next_month_button = 5,
	placement = "top_right",
	previous_month_button = 4,
	radius = 9,
	start_sunday = false,
})

local time = wibox.widget({
	bg = beautiful.none,
	fg = beautiful.fg_time,
	widget = wibox.container.background,
	{
		font = beautiful.font,
		widget = wibox.widget.textclock,
	},
})

time:connect_signal("button::press", function(_, _, _, button)
	if button == 1 then
		calendar.toggle()
	end
end)

local layoutbox = wibox.widget({
	bg = beautiful.none,
	fg = beautiful.fg_time,
	widget = wibox.container.background,
	{
		widget = wibox.container.margin,
		margins = 5,
		{
			widget = awful.widget.layoutbox({
				buttons = {
					awful.button({}, 1, function()
						awful.layout.inc(1)
					end),
					awful.button({}, 3, function()
						awful.layout.inc(-1)
					end),
					awful.button({}, 4, function()
						awful.layout.inc(1)
					end),
					awful.button({}, 5, function()
						awful.layout.inc(-1)
					end),
				},
			}),
		},
	},
})

local function set_wallpaper(s)
	-- Wallpaper
	if beautiful.wallpaper then
		local wallpaper = beautiful.wallpaper
		-- If wallpaper is a function, call it with the screen
		if type(wallpaper) == "function" then
			wallpaper = wallpaper(s)
		end
		gears.wallpaper.maximized(wallpaper, s, true)
	end
end

awful.screen.connect_for_each_screen(set_wallpaper)

-- Re-set wallpaper when a screen's geometry changes (e.g. different resolution)
screen.connect_signal("property::geometry", set_wallpaper)

local systray = wibox.widget.systray()
systray:set_base_size(24)

screen.connect_signal("request::desktop_decoration", function(s)
	awful.tag({ "1", "2", "3", "4", "5" }, s, awful.layout.layouts[1])

	awful.popup({
		bg = beautiful.none,
		placement = function(c)
			(awful.placement.top + awful.placement.maximize_horizontally)(
				c,
				{ margins = { top = 10, left = 10, right = 10 } }
			)
		end,
		shape = gears.shape.rect,
		screen = s,
		widget = {
			{
				bg = beautiful.none,
				widget = wibox.container.background,
				{
					{ -- Left widgets
						{ widget = require("ui.bar.taglist")(s) },
						widget = wibox.container.margin,
						margins = 5,
					},
					nil,
					{ -- Right widgets
						bg = beautiful.bg_bar,
						widget = wibox.container.background,
						shape = function(cr, width, height)
							gears.shape.rounded_rect(cr, width, height, 9)
						end,
						{
							bottom = 0,
							left = 10,
							right = 10,
							top = 0,
							widget = wibox.container.margin,
							{
								{
									widget = volume_widget({
										main_color = beautiful.fg_bar,
										margins = 11,
										mute_color = beautiful.bg_urgent,
										shape = "rounded_rect",
										widget_type = "horizontal_bar",
										width = 80,
										with_icon = false,
									}),
								},
								{
									systray,
									widget = wibox.container.margin,
									margins = 5,
								},
								{ widget = layoutbox },
								{ widget = time },
								bg = beautiful.bg_focus,
								forced_height = 30,
								layout = wibox.layout.fixed.horizontal,
								spacing = 5,
								valign = "center",
							},
						},
					},
					layout = wibox.layout.align.horizontal,
					margins = 0,
					widget = wibox.container.margin,
				},
			},
			{
				{ widget = require("ui.bar.tasklist")(s) },
				halign = "center",
				widget = wibox.container.place,
			},
			layout = wibox.layout.stack,
		},
	}):struts({ top = 40 })
end)
