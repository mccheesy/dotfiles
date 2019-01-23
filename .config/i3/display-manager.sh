#!/bin/bash

EXTERNAL=$(xrandr | grep "^DP1 connected" | egrep -o '[0-9]+x[0-9]+\+')
EXTERNALW=$(echo "$EXTERNAL" | egrep -o '^[0-9]+x' | egrep -o '[0-9]+')
EXTERNALH=$(echo "$EXTERNAL" | egrep -o 'x[0-9]+' | egrep -o '[0-9]+')

INTERNAL=$(xrandr | grep "^eDP1 connected" | egrep -o '[0-9]+x[0-9]+\+')
INTERNALW=$(echo "$INTERNAL" | egrep -o '^[0-9]+x' | egrep -o '[0-9]+')

HOFFSET=$(($EXTERNALW - $INTERNALW ))

HOFFSET=$(($HOFFSET / 2))
VOFFSET=$EXTERNALH

if [[ ${#EXTERNAL} -eq 0 ]]; then # not connected
	xrandr --output eDP1 --pos 0x0
else
	xrandr --output DP1 --pos 0x0
	xrandr --output eDP1 --pos ${HOFFSET}x${VOFFSET}
fi

#if [  -eq $EXTERNAL_OUTPUT ]; then
#        monitor_mode="EXTERNAL"
#        xrandr --output $INTERNAL_OUTPUT --off --output $EXTERNAL_OUTPUT --auto
#elif [ $monitor_mode = "INTERNAL" ]; then
#        monitor_mode="CLONES"
#        xrandr --output $INTERNAL_OUTPUT --auto --output $EXTERNAL_OUTPUT --auto --same-as $INTERNAL_OUTPUT
#else
#        monitor_mode="all"
#        xrandr --output $INTERNAL_OUTPUT --auto --output $EXTERNAL_OUTPUT --auto --left-of $INTERNAL_OUTPUT
#fi
#echo "${monitor_mode}" > /tmp/monitor_mode.dat

