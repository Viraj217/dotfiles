#!/bin/bash

WALLPAPER_DIR="/home/Viraj/Wallpapers/Animated/"
INTERVAL=60

while true; do
    VIDEO=$(find "$WALLPAPER_DIR" -type f -name "*.mp4" | shuf -n 1)
    killall mpvpaper
    mpvpaper -o "loop no-audio panscan=1" '*' "$VIDEO" &
    sleep $INTERVAL
done
