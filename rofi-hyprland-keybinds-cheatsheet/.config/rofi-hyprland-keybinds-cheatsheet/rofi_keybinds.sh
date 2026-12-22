#!/bin/bash
# Keybind cheatsheet. Reads key, description and command from each hl.bind in keybinds*.lua.
# The description comes from the bind's `description` option.
C="${XDG_CONFIG_HOME:-$HOME/.config}"
D="$C/hypr"

mapfile -t ROWS < <(lua - "$D" "$C" <<'EOF'
package.path = arg[1] .. "/?.lua;" .. package.path
local function dsp(p) return setmetatable({}, {
    __index = function(_, k) return dsp(p .. "." .. k) end,
    __call = function(_, ...) return { p = p, a = { ... } } end }) end
local const = { ["window.close"] = "killactive", ["window.float"] = "togglefloating", ["window.pseudo"] = "pseudo", ["window.drag"] = "movewindow" }
local function esc(s) return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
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
hl = {
    dsp = dsp("hl.dsp"),
    bind = function(keys, dispatcher, opts)
        -- Function dispatchers (e.g. last-workspace helpers) have no shell command.
        local c = (type(dispatcher) == "table" and dispatcher.p) and cmd(dispatcher) or ""
        local desc = (type(opts) == "table" and opts.description) or ""
        print(keys .. "\t" .. esc(desc) .. "\t" .. esc(c))
    end,
}
dofile(arg[1] .. "/modules/keybinds.lua")
local pf = io.open(arg[2] .. "/shell-profile", "r")
local sel = pf and pf:read("*l") or "legacy"
if sel ~= "noctalia" then sel = "legacy" end
dofile(arg[1] .. "/modules/keybinds-" .. sel .. ".lua")
EOF
)

if [[ ${#ROWS[@]} -eq 0 ]]; then
    notify-send "Hyprland keybinds" "Could not load keybinds" 2>/dev/null
    exit 1
fi

CHOICE=$(printf '%s\n' "${ROWS[@]}" \
    | awk -F'\t' 'BEGIN { OFS = "\t" } { print $1, $2, "<span color=\"gray\">" $3 "</span>" }' \
    | column -t -s $'\t' \
    | rofi -dmenu -i -markup-rows -p "Hyprland Keybinds:")
[[ -z "$CHOICE" ]] && exit 0

CMD=$(sed -E 's/.*<span color="gray">(.*)<\/span>.*/\1/; s/&amp;/\&/g; s/&lt;/</g; s/&gt;/>/g' <<<"$CHOICE")
[[ -z "$CMD" ]] && exit 0

if [[ $CMD == exec\ * ]]; then sh -c "${CMD#exec }" &
else hyprctl dispatch $CMD; fi
