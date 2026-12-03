#!/bin/bash

set -euo pipefail

avatar="$HOME/.face"
assets="/usr/share/sddm/themes/pixie/assets"
noctalia_settings="$HOME/.local/state/noctalia/settings.toml"
noctalia_settings_fallback="$HOME/.config/noctalia/config.toml"

current_wallpaper=$(tq -r ".wallpaper.last.path" -f "$noctalia_settings" 2>/dev/null || tq -r ".wallpaper.last.path" -f "$noctalia_settings_fallback")

last_wallpaper="$(tq -r '.wallpaper.last.path' -f "$noctalia_settings")"
default_wallpaper="$(noctalia msg wallpaper-get)"

cp -- "$avatar" "${assets}/avatar.jpg"
cp -- "$current_wallpaper" "${assets}/background.jpg"


if [ "$last_wallpaper" == "$default_wallpaper" ]; then
	if pgrep -x mpvpaper > /dev/null; then
		noctalia msg plugin noctalia/mpvpaper:service all clear-all
		noctalia msg wallpaper-set "$default_wallpaper"
	fi
fi
