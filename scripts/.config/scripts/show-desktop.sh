#!/bin/env sh
TMP_FILE="$XDG_RUNTIME_DIR/hyprland-show-desktop.tsv"
SPECIAL="special:desktop"
TAB=$(printf '\t')

if [ -s "$TMP_FILE" ]; then
  hyprctl clients -j | jq -r --arg s "$SPECIAL" '.[] | select(.workspace.name == $s) | .address' > "$TMP_FILE.special"

  VALID=0
  : > "$TMP_FILE.new"
  while IFS="$TAB" read -r address workspace; do
    [ -n "$address" ] && [ -n "$workspace" ] || continue
    grep -Fxq "$address" "$TMP_FILE.special" || continue
    VALID=$((VALID + 1))
    hyprctl dispatch "hl.dsp.window.move({ workspace = \"$workspace\", window = \"address:$address\", follow = false })" >/dev/null ||
      printf '%s\t%s\n' "$address" "$workspace" >> "$TMP_FILE.new"
  done < "$TMP_FILE"

  rm -f "$TMP_FILE.special"
  if [ "$VALID" -gt 0 ]; then
    if [ -s "$TMP_FILE.new" ]; then
      mv "$TMP_FILE.new" "$TMP_FILE"
    else
      rm -f "$TMP_FILE" "$TMP_FILE.new"
    fi
    exit 0
  fi
  rm -f "$TMP_FILE" "$TMP_FILE.new"
fi

WORKSPACES=$(hyprctl monitors -j | jq -c '[.[] | select(.disabled | not) | .activeWorkspace.name | select((startswith("special:")) | not)] | unique')
hyprctl clients -j | jq -r --argjson ws "$WORKSPACES" '.[] | select(.workspace.name as $n | $ws | index($n)) | [.address, .workspace.name] | @tsv' > "$TMP_FILE.list"

: > "$TMP_FILE.new"
while IFS="$TAB" read -r address workspace; do
  [ -n "$address" ] && [ -n "$workspace" ] || continue
  hyprctl dispatch "hl.dsp.window.move({ workspace = \"$SPECIAL\", window = \"address:$address\", follow = false })" >/dev/null &&
    printf '%s\t%s\n' "$address" "$workspace" >> "$TMP_FILE.new"
done < "$TMP_FILE.list"

rm -f "$TMP_FILE.list"
if [ -s "$TMP_FILE.new" ]; then
  mv "$TMP_FILE.new" "$TMP_FILE"
else
  rm -f "$TMP_FILE.new"
fi
