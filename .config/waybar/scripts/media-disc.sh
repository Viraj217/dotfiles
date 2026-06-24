#!/usr/bin/env bash
# Outputs JSON for a Waybar custom module reflecting current playerctl status.
# GTK CSS has no "transform", so we fake rotation by cycling quarter-circle glyphs.
frames=("◐" "◓" "◑" "◒")
status=$(playerctl status 2>/dev/null)

case "$status" in
  Playing)
    idx=$(( $(date +%s) % 4 ))
    echo "{\"text\":\"${frames[$idx]}\",\"class\":\"playing\",\"tooltip\":\"Playing\"}"
    ;;
  Paused)
    echo "{\"text\":\"◑\",\"class\":\"paused\",\"tooltip\":\"Paused\"}"
    ;;
  *)
    echo "{\"text\":\"○\",\"class\":\"stopped\",\"tooltip\":\"No media\"}"
    ;;
esac
