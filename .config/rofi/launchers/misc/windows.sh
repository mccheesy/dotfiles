#!/usr/bin/env bash

## Author  : James McCleese
## Mail    : jmccleese@gmail.com
## Github  : @mccheesy

# Available Styles
# >> Created and tested on : rofi 1.7.2
#
# blurry	blurry_full		kde_simplemenu		kde_krunner		launchpad
# gnome_do	slingshot		appdrawer			appdrawer_alt	appfolder
# column	row				row_center			screen			row_dock		row_dropdown

theme="gnome_do"
dir="$HOME/.config/rofi/launchers/misc"

rofi -no-lazy-grab -show window -modi window -theme $dir/"$theme"
