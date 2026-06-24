#!/bin/bash

if pgrep -x "wayvnc" > /dev/null
then
    killall wayvnc
    hyprctl output remove tablet
    (sleep 0.5 && killall waybar && waybar) & disown
else
    hyprctl output create headless tablet
    sleep 1
    hyprctl keyword monitor tablet,1920x1200@60,1920x0,1
    wayvnc -r -o tablet 0.0.0.0 5900 &
    (sleep 0.5 && killall waybar && waybar) & disown
fi
