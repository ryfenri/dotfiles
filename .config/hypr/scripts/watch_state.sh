#!/usr/bin/env bash
set -euo pipefail

STATE="$HOME/.config/hypr/state.json"
DIR="$(dirname "$STATE")"
verify_wallpaper="$HOME/.config/hypr/scripts/verify_wallpaper.sh"

DEFAULTS_FILE="$HOME/.config/hypr/default_state.json"
DEFAULTS="$(jq -cS . "$DEFAULTS_FILE")" \
	|| { echo "defaults em falta ou JSON inválido: $DEFAULTS_FILE" >&2; exit 1; }

exec 9>"/tmp/hypr-state-watch.lock"
flock -n 9 || exit 0

PREVIOUS='{}'   # estado da aplicação anterior
CURRENT='{}'    # estado em vigor agora, já com defaults

# valor de uma chave no estado atual
val() { jq -r --arg k "$1" '.[$k]' <<< "$CURRENT"; }

# a chave mudou entre a aplicação anterior e agora?
changed() {
  [ "$(jq -c --arg k "$1" '.[$k]' <<< "$PREVIOUS")" != "$(jq -c --arg k "$1" '.[$k]' <<< "$CURRENT")" ]
}

apply_changes() {
	# ---- ações por chave: só correm se essa chave mudou ----
	if changed powersaverMode; then
		is_powersaver=$(val powersaverMode)

		if [ "$is_powersaver" = "true" ]; then
			noctalia msg power-set power-saver &
		else
			noctalia msg power-set balanced &
		fi

		"$verify_wallpaper" "$is_powersaver" &
	fi

	# ---- reload: o config Lua lê o state.json todo, corre sempre que algo mudou ----
	hyprctl reload || true
	wait
}

check_and_apply() {
  local snap canon

  snap="$(cat "$STATE" 2>/dev/null)" || return 0
  canon="$(jq -cS --argjson d "$DEFAULTS" '$d + .' <<< "$snap" 2>/dev/null)" || return 0
  [ -n "$canon" ] || return 0

  if [ "$canon" = "$CURRENT" ]; then return 0; fi
  PREVIOUS="$CURRENT"
  CURRENT="$canon"

  apply_changes
}

check_and_apply

inotifywait -m -q -e close_write,moved_to --format '%f' "$DIR" 9>&- |
while read -r file; do
  [ "$file" = "state.json" ] || continue
  check_and_apply
done
