# vpn-toggle.sh: connect if disconnected, disconnect if connected.
if "$(dirname "$0")/vpn-status.sh" | grep -q '"class":"connected"'; then
  protonvpn disconnect
else
  notify-send "Proton VPN" "Connecting..."
  protonvpn connect
fi
pkill -RTMIN+8 waybar   
