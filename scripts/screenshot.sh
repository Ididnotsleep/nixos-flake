#!/bin/sh
# uso: screenshot.sh region-clip | region-file | full-file

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y%m%d-%H%M%S).png"

case "$1" in
  region-clip)
    area="$(slurp)" || exit 0          # Esc cancels
    grim -g "$area" - | wl-copy
    notify-send "Screenshot" "Copied to clipboard"
    ;;
  region-file)
    area="$(slurp)" || exit 0
    grim -g "$area" "$file" && notify-send "Screenshot saved" "$file"
    ;;
  full-file)
    grim "$file" && notify-send "Screenshot saved" "$file"
    ;;
esac
