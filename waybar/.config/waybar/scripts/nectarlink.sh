#!/usr/bin/env bash
set -o pipefail

ICON_ON=""
ICON_OFF=""

token_file="${XDG_DATA_HOME:-$HOME/.local/share}/Nectarlink/api-token.json"
read -r port token < <(jq -r '[.port, .token] | @tsv' "$token_file" 2>/dev/null)

curl -sf -m 2 -H "Authorization: Bearer $token" "http://127.0.0.1:$port/v1/devices" |
    jq -c --arg on "$ICON_ON" --arg off "$ICON_OFF" '
        [.devices // [] | .[] | select(.online) | .name] as $d
        | if $d == [] then {text: $off, tooltip: "No devices connected", class: "disconnected"}
          else {text: "\($on) \($d | length)", tooltip: ($d | join("\n")), class: "connected"} end' ||
    echo "{\"text\": \"$ICON_OFF\", \"tooltip\": \"No devices connected\", \"class\": \"disconnected\"}"
