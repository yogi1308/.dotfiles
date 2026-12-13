#!/usr/bin/env bash
# Rofi picker for switching the desktop shell profile.

choice=$(printf '%s\n' legacy quickshell noctalia |
  rofi -dmenu )

[[ -n "${choice:-}" ]] || exit 0

notify-send "Shell" "Selected: $choice"
exec "$HOME/.config/scripts/shell-switch" "$choice"
