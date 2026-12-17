#!/bin/bash
# Keybind cheatsheet. Desc = comment above each bind in keybinds.lua.
C="${XDG_CONFIG_HOME:-$HOME/.config}"
D="$C/hypr"

mapfile -t RAW < <(lua - "$D" "$C" <<'EOF'
package.path = arg[1] .. "/?.lua;" .. package.path
local function dsp(p) return setmetatable({}, {
    __index = function(_, k) return dsp(p .. "." .. k) end,
    __call = function(_, ...) return { p = p, a = { ... } } end }) end
local const = { ["window.close"] = "killactive", ["window.float"] = "togglefloating", ["window.pseudo"] = "pseudo", ["window.drag"] = "movewindow" }
local function cmd(d)
    local a, n, t = d.a, d.p:sub(8), type(d.a[1]) == "table" and d.a[1] or {}
    if const[n] then return const[n]
    elseif n == "exec_cmd" then return "exec " .. a[1]
    elseif n == "focus" then return t.workspace and "workspace " .. t.workspace or "movefocus " .. ({ left = "l", right = "r", up = "u", down = "d" })[t.direction]
    elseif n == "window.swap" then return "movewindow " .. t.direction
    elseif n == "window.move" then return "movetoworkspace " .. t.workspace
    elseif n == "window.resize" then return (t.x or t.y) and "resizeactive " .. (t.x or 0) .. " " .. (t.y or 0) or "resizewindow"
    elseif n == "layout" then return "layoutmsg " .. a[1] end
    return n
end
hl = { dsp = dsp("hl.dsp"), bind = function(k, d) print(k .. "\t" .. cmd(d):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end }
dofile(arg[1] .. "/modules/keybinds.lua")
local pf = io.open(arg[2] .. "/shell-profile", "r")
local sel = pf and pf:read("*l") or "legacy"
if sel ~= "noctalia" then sel = "legacy" end
dofile(arg[1] .. "/modules/keybinds-" .. sel .. ".lua")
EOF
)

sel=$(cat "$C/shell-profile" 2>/dev/null); [ "$sel" = noctalia ] || sel=legacy
mapfile -t DESCS < <(awk '/^--/{d=$0} /hl\.bind\(/{print d}' "$D/modules/keybinds.lua" "$D/modules/keybinds-$sel.lua" | sed 's/^-- *//')

BINDINGS=()
for i in "${!RAW[@]}"; do
    IFS=$'\t' read -r k c <<<"${RAW[i]}"
    BINDINGS+=("$k"$'\t'"${DESCS[i]:-}"$'\t'"<span color=\"gray\">$c</span>")
done

CHOICE=$(printf '%s\n' "${BINDINGS[@]}" | column -t -s $'\t' | rofi -dmenu -i -markup-rows -p "Hyprland Keybinds:")
[[ -z "$CHOICE" ]] && exit 0

CMD=$(sed -E 's/.*<span color="gray">(.*)<\/span>.*/\1/; s/&amp;/\&/g; s/&lt;/</g; s/&gt;/>/g' <<<"$CHOICE")

if [[ $CMD == exec\ * ]]; then sh -c "${CMD#exec }" &
else hyprctl dispatch $CMD; fi
