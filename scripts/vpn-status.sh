
out=$(protonvpn status 2>&1)

if printf '%s' "$out" | grep -qi 'not connected\|disconnected'; then
  state=disconnected; text="VPN off"
elif printf '%s' "$out" | grep -qi 'connected'; then
  state=connected; text="VPN on"
else
  state=unknown; text="VPN ?"
fi

tooltip=$(printf '%s' "$out" | sed ':a;N;$!ba;s/\n/\\n/g; s/"/\\"/g')
printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' "$text" "$tooltip" "$state"
