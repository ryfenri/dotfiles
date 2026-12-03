#!/bin/bash

NOCTALIA_SETTINGS="$HOME/.local/state/noctalia/settings.toml"
NOCTALIA_SETTINGS_FALLBACK="$HOME/.config/noctalia/config.toml"

last_wallpaper="$(tq -r '.wallpaper.last.path' -f "$NOCTALIA_SETTINGS" 2>/dev/null || tq -r '.wallpaper.last.path' -f "$NOCTALIA_SETTINGS_FALLBACK")"
default_wallpaper="$(noctalia msg wallpaper-get)"

is_powersaver="$1"

if [ "$last_wallpaper" != "$default_wallpaper" ]; then
	if [ "$is_powersaver" = "true" ]; then
		noctalia msg plugin noctalia/mpvpaper:service all pause
	else
		noctalia msg plugin noctalia/mpvpaper:service all resume
	fi
fi
