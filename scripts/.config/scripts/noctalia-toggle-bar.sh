#!/usr/bin/env bash
# Toggle Noctalia bar.default between docked and auto-hiding:
#
#   visible/docked: auto_hide=false, reserve_space=true,  background_opacity=1.0, border_width=2, margin_edge=0, margin_ends=0
#   hidden:         auto_hide=true,  reserve_space=false, background_opacity=0.0, border_width=0, margin_edge=2, margin_ends=2
#
# Uses config-set (not the bar-reserve-toggle/bar-auto-hide-set runtime
# overrides) so the new values apply immediately, persist across restarts,
# and can be read back with config-get on the next press.
set -euo pipefail

flip() {
	case "$1" in
		true) echo false ;;
		false) echo true ;;
		*) echo "noctalia-toggle-bar: unexpected boolean '$1' for $2" >&2; exit 1 ;;
	esac
}

auto_hide=$(noctalia msg config-get bar.default.auto_hide)
reserve_space=$(noctalia msg config-get bar.default.reserve_space)

new_auto_hide=$(flip "$auto_hide" bar.default.auto_hide)
new_reserve_space=$(flip "$reserve_space" bar.default.reserve_space)

# Hidden bar gets no background and floats 2px inset; the docked bar is
# opaque and flush with the edge/ends (margin 0).
if [ "$new_auto_hide" = true ]; then
	new_background_opacity=0.0
	new_margin_edge=2
	new_margin_ends=2
	new_border_width=0
    
else
	new_background_opacity=1.0
	new_margin_edge=0
	new_margin_ends=0
	new_border_width=1
fi

noctalia msg config-set bar.default.auto_hide "$new_auto_hide"
noctalia msg config-set bar.default.reserve_space "$new_reserve_space"
noctalia msg config-set bar.default.background_opacity "$new_background_opacity"
noctalia msg config-set bar.default.border_width "$new_border_width"
noctalia msg config-set bar.default.margin_edge "$new_margin_edge"
noctalia msg config-set bar.default.margin_ends "$new_margin_ends"
