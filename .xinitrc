#!/bin/sh

userresources=$HOME/.Xresources
usermodmap=$HOME/.Xmodmap
sysresources=/etc/X11/xinit/.Xresources
sysmodmap=/etc/X11/xinit/.Xmodmap

# merge in defaults and keymaps

if [ -f $sysresources ]; then
    xrdb -merge $sysresources
fi

if [ -f $sysmodmap ]; then
    xrdb -merge $sysmodmap
fi

if [ -f $userresources ]; then
    xrdb -merge $userresources
fi

if [ -f $usermodmap ]; then
    xrdb -merge $usermodmap
fi

if [ -d /etc/X11/xinit/xinitrc.d ]; then
    for f in /etc/X11/xinit/xinitrc.d/?*.sh ; do
        [ -x "$f" ] && . "$f"
    done
    unset f
fi

if [[ "$(tty)" == '/dev/tty1' ]]; then
    # enable natural scroliing
    xinput set-prop "DELL081C:00 044E:121F Touchpad" "libinput Natural Scrolling Enabled" 1
    # enable tap to click
    xinput set-prop "DELL081C:00 044E:121F Touchpad" "libinput Tapping Enabled" 1

    exec i3
fi
