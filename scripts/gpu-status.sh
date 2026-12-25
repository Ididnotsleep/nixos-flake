
WARN=90    # junction temperature (C) that turns the module yellow
CRIT=105   # ...and red. Tune after observing under load / reading temp*_crit.

# Find the amdgpu device (the one exposing gpu_busy_percent)
dev=""
for d in /sys/class/drm/card1/device; do
  if [ -r "$d/gpu_busy_percent" ]; then dev=$d; break; fi
done
if [ -z "$dev" ]; then
  echo '{"text":"n/a","class":"critical"}'
  exit 0
fi
hw=$(ls -d "$dev"/hwmon/hwmon5 2>/dev/null | head -n 1)

# Temperature sensors are labeled: map by label instead of assuming numbers
edge=""; junction=""; mem=""
for f in "$hw"/temp*_label; do
  [ -r "$f" ] || continue
  n=${f##*/temp}; n=${n%_label}
  v=$(( $(cat "$hw/temp${n}_input") / 1000 ))
  case "$(cat "$f")" in
    edge) edge=$v ;;
    junction) junction=$v ;;
    mem) mem=$v ;;
  esac
done
temp=${junction:-${edge:-0}}

busy=$(cat "$dev/gpu_busy_percent")
used=$(cat "$dev/mem_info_vram_used")
total=$(cat "$dev/mem_info_vram_total")
p=$(cat "$hw/power1_average" 2>/dev/null || cat "$hw/power1_input" 2>/dev/null || echo 0)
fan=$(cat "$hw/fan1_input" 2>/dev/null || echo 0)

used_gb=$(awk -v b="$used" 'BEGIN { printf "%.1f", b / 1073741824 }')
total_gb=$(awk -v b="$total" 'BEGIN { printf "%.0f", b / 1073741824 }')
watts=$(( p / 1000000 ))

class=normal
[ "$temp" -ge "$WARN" ] && class=warning
[ "$temp" -ge "$CRIT" ] && class=critical

printf '{"text":"%s%% %s°C","tooltip":"Usage %s%%\\nJunction %s°C / Edge %s°C / Mem %s°C\\nVRAM %s / %s GB\\nPower %s W\\nFan %s RPM","class":"%s"}\n' \
  "$busy" "$temp" "$busy" "${junction:-?}" "${edge:-?}" "${mem:-?}" "$used_gb" "$total_gb" "$watts" "$fan" "$class"
