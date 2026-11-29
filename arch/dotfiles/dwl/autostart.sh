#!/usr/bin/env bash

export XDG_CURRENT_DESKTOP=dwl
export XDG_SESSION_DESKTOP=dwl
export XCURSOR_THEME=Sweet
export XCURSOR_SIZE=16

dbus-update-activation-environment --systemd \
  WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XCURSOR_THEME XCURSOR_SIZE 2>/dev/null || \
  dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XCURSOR_THEME XCURSOR_SIZE 2>/dev/null || true

# Apply GTK/Qt theme settings
"$HOME/.config/hypr/scripts/gtkthemes" >/dev/null 2>&1 &

# Wallpaper (swaybg primary, hyprpaper fallback)
WALLPAPER="$HOME/Pictures/wallpapers/wallhaven-gwwywd_1920x1080.png"
if command -v swaybg >/dev/null 2>&1; then
  pkill -x swaybg 2>/dev/null || true
  swaybg -i "$WALLPAPER" -m fill >/dev/null 2>&1 &
elif command -v hyprpaper >/dev/null 2>&1; then
  pkill -x hyprpaper 2>/dev/null || true
  hyprpaper >/dev/null 2>&1 &
fi

# Status bar (stop Hyprland waybar.service if active to avoid collision)
systemctl --user stop waybar.service 2>/dev/null || true
pkill -x waybar 2>/dev/null || true
waybar --config "$HOME/.config/dwl/waybar-config.jsonc" --style "$HOME/.config/dwl/waybar-style.css" >/dev/null 2>&1 &

# Notification daemon
pkill -x mako 2>/dev/null || true
mako --config "$HOME/.config/hypr/mako/config" >/dev/null 2>&1 &

# Polkit agent
if ! pgrep -x polkit-gnome-authentication-agent-1 >/dev/null 2>&1; then
  /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 >/dev/null 2>&1 &
fi

# Idle daemon
pkill -x hypridle 2>/dev/null || true
hypridle -c "$HOME/.config/hypr/hypridle.conf" >/dev/null 2>&1 &

# Network manager tray applet
pkill -x nm-applet 2>/dev/null || true
nm-applet --indicator >/dev/null 2>&1 &

# Clipboard history
pkill -f "wl-paste.*cliphist" 2>/dev/null || true
wl-paste --watch cliphist store >/dev/null 2>&1 &
wl-paste --type image --watch cliphist store >/dev/null 2>&1 &
