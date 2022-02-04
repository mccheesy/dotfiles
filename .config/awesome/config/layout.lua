local awful = require("awful")
local beautiful = require("beautiful")
local bling = require("bling")
local lain = require("lain")

local aw = awful.layout.suit
local bl = bling.layout
local la = lain.layout

-- Config lain settings
la.termfair.center.nmaster = 3
la.termfair.center.ncol = 1

-- Setup custom magnifier 16x9 layout
aw.magnifier16x9 = require("config.magnifier-16x9")
beautiful.layout_magnifier16x9 = beautiful.layout_magnifier

awful.layout.layouts = {
	la.centerwork,
	bl.centered,
	aw.magnifier16x9,
	aw.floating,
}
