-- Shell-specific keybinds for the legacy shell (Waybar/rofi/SwayNC).
-- Loaded when ~/.config/shell-profile is "legacy" or "quickshell".
local vars = require("modules.vars")

-- App launcher (rofi)
hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("pkill rofi || " .. vars.menu))
-- Emoji picker (rofimoji)
hl.bind(vars.mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("pkill rofi || rofimoji"))
-- Clipboard history (clipse)
hl.bind(
	vars.mainMod .. " + SHIFT + V",
	hl.dsp.exec_cmd("pkill clipse || " .. vars.terminal .. " --class clipse -e 'clipse'")
)
-- Lock screen
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("hyprlock"))
-- Exit Hyprland
hl.bind(
	vars.mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)
-- Dismiss notifications
hl.bind(vars.mainMod .. " + Escape", hl.dsp.exec_cmd("swaync-client -C"))
-- Restart Waybar
hl.bind(vars.mainMod .. " + ALT + R", hl.dsp.exec_cmd("killall waybar && waybar &"))
-- Toggle Waybar visibility
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("pkill -USR1 waybar &"))
-- Toggle sleep inhibition
hl.bind(
	vars.mainMod .. " + SHIFT + I",
	hl.dsp.exec_cmd(
		"pkill -f '^sleep 100000000' && notify-send 'nosleep OFF' || (systemd-inhibit --what=sleep:idle:handle-lid-switch sleep 100000000 & notify-send 'nosleep ON'); pkill -RTMIN+8 waybar"
	)
)
