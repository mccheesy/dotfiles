#!/bin/sh

WALL=$HOME/Pictures/wallpaper

if [[ -f "$WALL.png" ]]; then
    WALL+=".png"
elif [[ -f "$WALL.jpg" ]]; then
    WALL+=".jpg"
fi

feh --bg-scale $WALL
