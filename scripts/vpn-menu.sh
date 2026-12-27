#!/bin/sh
# vpn-menu.sh: pick a country and connect (wofi dmenu).
# Edit the list to match the countries your plan allows.
choice=$(printf 'Fastest\nUS\nNL\nJP\nDisconnect\n' | wofi --dmenu --prompt "Proton VPN")
[ -z "$choice" ] && exit 0
case "$choice" in
  Fastest)    protonvpn connect ;;
  Disconnect) protonvpn disconnect ;;
  *)          protonvpn connect --country "$choice" ;;
esac
pkill -RTMIN+8 waybar
