#!/usr/bin/env bash
# OpenVPN status for Waybar (JSON output).
# Icons are defined in config.jsonc ("format-icons"), the script only reports the state:
#   alt/class = connected | disconnected
if pgrep -x openvpn >/dev/null; then
  iface=$(ip -o link show | awk -F': ' '$2 ~ /^tun[0-9]+/ {print $2; exit}')
  addr=""
  [ -n "$iface" ] && addr=$(ip -4 -o addr show dev "$iface" 2>/dev/null | awk '{print $4}')
  printf '{"text":"connected","alt":"connected","class":"connected","tooltip":"OpenVPN: connected\\n%s %s"}\n' "$iface" "$addr"
else
  printf '{"text":"disconnected","alt":"disconnected","class":"disconnected","tooltip":"OpenVPN: disconnected"}\n'
fi
