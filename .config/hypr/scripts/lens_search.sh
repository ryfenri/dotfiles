#!/bin/bash

set -euo pipefail

#resp=$(curl -sf -F 'files[]=@-;filename=shot.png;type=image/png' https://uguu.se/upload) \
#  || { noctalia msg notification-show "Lens" "Upload failed"; exit 1; }

resp=$(curl -sf -F 'files[]=@-;filename=shot.png;type=image/png' https://pomf.lain.la/upload.php) \
  || { noctalia msg notification-show "Lens" "Upload failed"; exit 1; }

url=$(jq -r '.files[0].url // empty' <<< "$resp")
[ -n "$url" ] || { noctalia msg notification-show "Lens" "No URL in response"; exit 1; }

enc=$(jq -rn --arg u "$url" '$u|@uri')
xdg-open "https://lens.google.com/uploadbyurl?url=${enc}"

noctalia msg osd-show photo-search Lens Searching Image

