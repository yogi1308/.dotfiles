-- Shell-specific keybinds for the legacy shell (Waybar/rofi/SwayNC).
-- Loaded when ~/.config/shell-profile is "legacy" or "quickshell".
local vars = require("modules.vars")

-- App launcher (rofi)
hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("pkill rofi || " .. vars.menu), { description = "App launcher" })
-- Emoji picker (rofimoji)
hl.bind(vars.mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("pkill rofi || rofimoji"), { description = "Emoji picker" })
-- Clipboard history (clipse)
hl.bind(
	vars.mainMod .. " + SHIFT + V",
	hl.dsp.exec_cmd("pkill clipse || " .. vars.terminal .. " --class clipse -e 'clipse'"),
	{ description = "Clipboard history" }
)
-- Lock screen
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })
-- Exit Hyprland
hl.bind(
	vars.mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"),
	{ description = "Exit Hyprland" }
)
-- Dismiss notifications
hl.bind(vars.mainMod .. " + Escape", hl.dsp.exec_cmd("swaync-client -C"), { description = "Dismiss notifications" })
-- Restart Waybar
hl.bind(vars.mainMod .. " + ALT + R", hl.dsp.exec_cmd("killall waybar && waybar &"), { description = "Restart Waybar" })
-- Toggle Waybar visibility
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("pkill -USR1 waybar &"), { description = "Toggle Waybar visibility" })
-- Toggle sleep inhibition
hl.bind(vars.mainMod .. " + SHIFT + I", hl.dsp.exec_cmd(
		"pkill -f '^sleep 100000000' && notify-send 'nosleep OFF' || (systemd-inhibit --what=sleep:idle:handle-lid-switch sleep 100000000 & notify-send 'nosleep ON'); pkill -RTMIN+8 waybar"),
	{ description = "Toggle sleep inhibition" }
)


-- Keybind cheatsheet
hl.bind(
	vars.mainMod .. " + CTRL + SPACE",
	hl.dsp.exec_cmd("pkill rofi || ~/.config/rofi-hyprland-keybinds-cheatsheet/rofi_keybinds.sh"),
	{ description = "Keybind cheatsheet" }
)


-- media (SwayOSD; swayosd-server is started by shell-switch in this mode)
-- Volume up
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; swayosd-client --output-volume +1"),
	{ locked = true, repeating = true, description = "Volume up" }
)
-- Volume down
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; swayosd-client --output-volume -1"),
	{ locked = true, repeating = true, description = "Volume down" }
)
-- Mute volume
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true, description = "Mute volume" })
-- Mute microphone
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd(
		'wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && (wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && swayosd-client --custom-message "Microphone" --custom-icon "source-volume-muted-symbolic" || swayosd-client --custom-message "Microphone" --custom-icon "source-volume-high-symbolic")'
	),
	{ locked = true, repeating = true, description = "Mute microphone" }
)
-- Brightness up
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness +5"), { locked = true, repeating = true, description = "Brightness up" })
-- Brightness down
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -5"), { locked = true, repeating = true, description = "Brightness down" })


-- Caps Lock indicator (keyboard backlight intentionally has no bind:
-- swayosd-server shows its OSD automatically on firmware changes)
hl.bind(
	"Caps_Lock",
	hl.dsp.exec_cmd(
		'sleep 0.2 && (cat /sys/class/leds/*capslock*/brightness | grep -q 1 && swayosd-client --custom-message "Caps Lock On" --custom-icon "caps-lock-on" || swayosd-client --custom-message "Caps Lock Off" --custom-icon "capslock-disabled-symbolic")'
	),
	{ locked = true, description = "Caps Lock" }
)


-- screenshots
-- Take a screenshot, then notify; clicking the notification opens it in satty.
local function screenshot(mode)
	return [[f="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d-%H%M%S)_hyprshot.png"; hyprshot -s -z -m ]]
		.. mode
		.. [[ -o "$HOME/Pictures/Screenshots" -f "${f##*/}" || true; for i in $(seq 50); do [ -f "$f" ] && break; sleep 0.1; done; [ -f "$f" ] || exit 0; sleep 0.1; [ "$(notify-send -a Hyprshot -i "$f" -t 10000 -A "default=Edit in Satty" "Screenshot saved" "Click to open in Satty")" = default ] && exec satty --filename "$f"]]
end


-- Screenshot (region)
hl.bind("PRINT", hl.dsp.exec_cmd(screenshot("region")), { description = "Screenshot region" })
-- Screenshot (window)
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd(screenshot("window")), { description = "Screenshot window" })
-- Screenshot (output)
hl.bind("CTRL + SHIFT + PRINT", hl.dsp.exec_cmd(screenshot("output")), { description = "Screenshot output" })


-- Color picker
hl.bind(vars.mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"), { description = "Color picker" })
