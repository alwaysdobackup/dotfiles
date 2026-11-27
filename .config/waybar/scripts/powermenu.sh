#!/usr/bin/env bash
# Power menu via rofi
choice=$(printf '%s\n' \
  "󰍃  Exit" \
  "󰤄  Sleep" \
  "󰜉  Reboot" \
  "󰐥  Poweroff" |
  rofi -dmenu -i -p "Power" -no-custom -lines 4 \
       -theme-str 'window {width: 260px;} listview {lines: 4;}')

case "$choice" in
  *Exit)     niri msg action quit ;;
  *Sleep)    systemctl suspend ;;
  *Reboot)   systemctl reboot ;;
  *Poweroff) systemctl poweroff ;;
esac
