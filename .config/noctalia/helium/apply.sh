#!/usr/bin/env bash
set -euo pipefail

theme_dir="${XDG_CACHE_HOME:-$HOME/.cache}/noctalia/helium/theme"
note_file="$theme_dir/INSTALL.txt"

mkdir -p "$theme_dir"

# Deletes compiled cache created by chromium inside the themes directory
rm -f "$theme_dir/Cached Theme.pak"

if [ ! -f "$note_file" ]; then
    cat >"$note_file" <<EOF
Noctalia theme for helium — load it once:

1. Open helium and go to helium://extensions
2. Enable Developer mode (top-right toggle)
3. Click "Load unpacked" and choose:
     $theme_dir

The theme stays installed: it points at this same folder, which Noctalia
rewrites on every palette change. Restart the browser after a theme or
palette update so the new colors are applied.
EOF
    echo "Noctalia helium: load the theme once from helium://extensions (details in $note_file)" >&2
fi
