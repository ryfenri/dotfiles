#!/usr/bin/env bash
set -euo pipefail

STATE="$HOME/.config/hypr/state.json"
DEFAULTS_FILE="$HOME/.config/hypr/default_state.json"

DEFAULTS="$(jq -cS . "$DEFAULTS_FILE")" \
	|| { echo "defaults em falta ou JSON inválido: $DEFAULTS_FILE" >&2; exit 1; }

usage() { echo "usage: $0 on|off|toggle|get <key>" >&2; exit 1; }

[ $# -eq 2 ] || usage
cmd="$1"; key="$2"

# chave tem de existir nos defaults (typo = erro)
jq -n -e --argjson d "$DEFAULTS" --arg k "$key" '$d | has($k)' >/dev/null \
  || { echo "unknown key: $key" >&2; exit 1; }

# lê o ficheiro uma vez; se não existe, parte de {}
cur="$(cat "$STATE" 2>/dev/null || echo '{}')"

canon() { jq -cS .; }

case "$cmd" in
  get)
    # só lê, nunca escreve
    jq -r --argjson d "$DEFAULTS" --arg k "$key" '($d + .)[$k]' <<< "$cur"
    exit 0 ;;
  on)     filter='.[$k] = true' ;;
  off)    filter='.[$k] = false' ;;
  toggle) filter='.[$k] |= not' ;;
  *)      usage ;;
esac

# merge dos defaults + alteração, numa só passagem
new="$(jq --argjson d "$DEFAULTS" --arg k "$key" "(\$d + .) | $filter" <<< "$cur")"

# só escreve se o conteúdo realmente mudou
if [ "$(canon <<< "$new")" != "$(canon <<< "$cur")" ]; then
  mkdir -p "$(dirname "$STATE")"
  printf '%s\n' "$new" > "$STATE.tmp" && mv "$STATE.tmp" "$STATE"
fi

# o apply eh feito no watch-state.sh
