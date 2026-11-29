#!/usr/bin/env bash
set -euo pipefail

# Cleanly exit the active Wayland compositor to return to SDDM session picker.
if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]]; then
  hyprctl dispatch exit 2>/dev/null || \
    hyprctl dispatch "hl.dsp.exit()" 2>/dev/null || \
    pkill -x -u "$USER" Hyprland 2>/dev/null || true
elif [[ -n "${NIRI_SOCKET:-}" ]] || pgrep -x -u "$USER" niri >/dev/null 2>&1; then
  niri msg action quit --skip-confirmation 2>/dev/null || \
    pkill -x -u "$USER" niri 2>/dev/null || true
elif pgrep -x -u "$USER" dwl >/dev/null 2>&1; then
  pkill -x -u "$USER" dwl
elif [[ -n "${XDG_SESSION_ID:-}" ]]; then
  loginctl terminate-session "$XDG_SESSION_ID"
else
  loginctl terminate-user "$USER"
fi
