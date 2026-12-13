local vars = require("modules.vars")

-- apps
-- Open terminal
hl.bind(vars.mainMod .. " + RETURN", hl.dsp.exec_cmd(vars.terminal))
-- Open file manager
hl.bind(vars.mainMod .. " + E", hl.dsp.exec_cmd(vars.fileManager))
-- Open browser
hl.bind(vars.mainMod .. " + W", hl.dsp.exec_cmd(vars.browser))
-- Yazi file manager
hl.bind(vars.mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(vars.terminal .. " yazi"))
-- OpenCode
hl.bind(vars.mainMod .. " + O", hl.dsp.exec_cmd(vars.terminal .. " opencode"))
-- Network manager (nmtui)
hl.bind(vars.mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("gtk-launch nmtui.desktop"))
-- Bluetooth manager (bluetui)
hl.bind(vars.mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(vars.terminal .. ' --class "bluetui" -e bluetui'))

-- rofi
-- App launcher (rofi)
hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("pkill rofi || " .. vars.menu))
-- Emoji picker (rofimoji)
hl.bind(vars.mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("pkill rofi || rofimoji"))
-- Keybind cheatsheet
hl.bind(
	vars.mainMod .. " + CTRL + SPACE",
	hl.dsp.exec_cmd("pkill rofi || ~/.config/rofi-hyprland-keybinds-cheatsheet/rofi_keybinds.sh")
)

-- windows
-- Close window
hl.bind(vars.mainMod .. " + C", hl.dsp.window.close())
-- Toggle floating
hl.bind(vars.mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- Toggle pseudo tiling
hl.bind(vars.mainMod .. " + P", hl.dsp.window.pseudo())
-- Toggle split
hl.bind(vars.mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- focus
-- Focus left
hl.bind(vars.mainMod .. " + LEFT", hl.dsp.focus({ direction = "left" }))
-- Focus right
hl.bind(vars.mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
-- Focus up
hl.bind(vars.mainMod .. " + UP", hl.dsp.focus({ direction = "up" }))
-- Focus down
hl.bind(vars.mainMod .. " + DOWN", hl.dsp.focus({ direction = "down" }))

-- swap
-- Swap window left
hl.bind(vars.mainMod .. " + SHIFT + LEFT", hl.dsp.window.swap({ direction = "l" }))
-- Swap window right
hl.bind(vars.mainMod .. " + SHIFT + RIGHT", hl.dsp.window.swap({ direction = "r" }))
-- Swap window up
hl.bind(vars.mainMod .. " + SHIFT + UP", hl.dsp.window.swap({ direction = "u" }))
-- Swap window down
hl.bind(vars.mainMod .. " + SHIFT + DOWN", hl.dsp.window.swap({ direction = "d" }))

-- resize
-- Resize right
hl.bind(vars.mainMod .. " + CTRL + RIGHT", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
-- Resize left
hl.bind(vars.mainMod .. " + CTRL + LEFT", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
-- Resize up
hl.bind(vars.mainMod .. " + CTRL + UP", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
-- Resize down
hl.bind(vars.mainMod .. " + CTRL + DOWN", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })

-- mouse
-- Drag window (mouse)
hl.bind(vars.mainMod .. " + mouse:272", hl.dsp.window.drag())
-- Resize window (mouse)
hl.bind(vars.mainMod .. " + mouse:273", hl.dsp.window.resize())

-- workspaces
-- Go to workspace 1
hl.bind(vars.mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
-- Go to workspace 2
hl.bind(vars.mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
-- Go to workspace 3
hl.bind(vars.mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
-- Go to workspace 4
hl.bind(vars.mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
-- Go to workspace 5
hl.bind(vars.mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
-- Go to workspace 6
hl.bind(vars.mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
-- Go to workspace 7
hl.bind(vars.mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
-- Go to workspace 8
hl.bind(vars.mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
-- Go to workspace 9
hl.bind(vars.mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
-- Go to workspace 10
hl.bind(vars.mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
-- Next workspace
hl.bind(vars.mainMod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
-- Previous workspace
hl.bind(vars.mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))

-- Move window to workspace 1
hl.bind(vars.mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
-- Move window to workspace 2
hl.bind(vars.mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
-- Move window to workspace 3
hl.bind(vars.mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
-- Move window to workspace 4
hl.bind(vars.mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
-- Move window to workspace 5
hl.bind(vars.mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
-- Move window to workspace 6
hl.bind(vars.mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
-- Move window to workspace 7
hl.bind(vars.mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
-- Move window to workspace 8
hl.bind(vars.mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
-- Move window to workspace 9
hl.bind(vars.mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
-- Move window to workspace 10
hl.bind(vars.mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- screenshots
-- Take a screenshot, then notify; clicking the notification opens it in satty.
local function screenshot(mode)
	return [[f="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d-%H%M%S)_hyprshot.png"; hyprshot -s -z -m ]]
		.. mode
		.. [[ -o "$HOME/Pictures/Screenshots" -f "${f##*/}" || true; for i in $(seq 50); do [ -f "$f" ] && break; sleep 0.1; done; [ -f "$f" ] || exit 0; sleep 0.1; [ "$(notify-send -a Hyprshot -i "$f" -t 10000 -A "default=Edit in Satty" "Screenshot saved" "Click to open in Satty")" = default ] && exec satty --filename "$f"]]
end

-- Screenshot (region)
hl.bind("PRINT", hl.dsp.exec_cmd(screenshot("region")))
-- Screenshot (window)
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd(screenshot("window")))
-- Screenshot (output)
hl.bind("CTRL + SHIFT + PRINT", hl.dsp.exec_cmd(screenshot("output")))

-- recording
-- Toggle recording (region)
hl.bind(
	vars.mainMod .. " + R",
	hl.dsp.exec_cmd(
		'pkill -x wl-screenrec && notify-send "Recording" "Stopped and saved" || (wl-screenrec -g "$(slurp)" -f ~/Videos/"Screen Recordings"/"Screen Recording $(date +%Y-%m-%d_%H-%M-%S).mp4" --low-power on --ffmpeg-encoder-options "rc_mode=CQP")'
	)
)
-- Toggle recording (screen)
hl.bind(
	vars.mainMod .. " + SHIFT + R",
	hl.dsp.exec_cmd(
		'pkill -x wl-screenrec && notify-send "Recording" "Stopped and saved" || (wl-screenrec -o eDP-1 -f ~/Videos/"Screen Recordings"/"Screen Recording $(date +%Y-%m-%d_%H-%M-%S).mp4" --low-power on --ffmpeg-encoder-options "rc_mode=CQP")'
	)
)


-- media
-- Volume up
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; swayosd-client --output-volume +1"),
	{ locked = true, repeating = true }
)
-- Volume down
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; swayosd-client --output-volume -1"),
	{ locked = true, repeating = true }
)
-- Mute volume
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true })
-- Mute microphone
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd(
		'wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && (wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && swayosd-client --custom-message "Microphone" --custom-icon "source-volume-muted-symbolic" || swayosd-client --custom-message "Microphone" --custom-icon "source-volume-high-symbolic")'
	),
	{ locked = true, repeating = true }
)
-- Brightness up
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness +5"), { locked = true, repeating = true })
-- Brightness down
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -5"), { locked = true, repeating = true })

-- Play/pause media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- Play/pause media
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- Next track
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
-- Previous track
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Caps Lock indicator
hl.bind(
	"Caps_Lock",
	hl.dsp.exec_cmd(
		'sleep 0.2 && (cat /sys/class/leds/*capslock*/brightness | grep -q 1 && swayosd-client --custom-message "Caps Lock On" --custom-icon "caps-lock-on" || swayosd-client --custom-message "Caps Lock Off" --custom-icon "capslock-disabled-symbolic")'
	),
	{ locked = true }
)


-- custom keybinds
-- Clipboard history (clipse)
hl.bind(vars.mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("pkill clipse || " .. vars.terminal .. " --class clipse -e 'clipse'"))
-- Extract text (OCR)
hl.bind(vars.mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/text-extractor.sh"))
-- Color picker
hl.bind(vars.mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))
-- Show desktop
hl.bind(vars.mainMod .. " + D", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/show-desktop.sh"))

-- Exit Hyprland
hl.bind(
	vars.mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)
-- Lock screen
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("hyprlock"))
-- Toggle sleep inhibition
hl.bind(vars.mainMod .. " + SHIFT + I", hl.dsp.exec_cmd("pkill -f '^sleep 100000000' && notify-send 'nosleep OFF' || (systemd-inhibit --what=sleep:idle:handle-lid-switch sleep 100000000 & notify-send 'nosleep ON'); pkill -RTMIN+8 waybar"))
-- Restart Waybar
hl.bind(vars.mainMod .. " + ALT + R", hl.dsp.exec_cmd("killall waybar && waybar &"))
-- Toggle Waybar visibility
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("pkill -USR1 waybar &"))
-- Shell menu (rofi)
hl.bind(vars.mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("~/.config/rofi/shell-menu.sh"))
-- Dismiss notifications
hl.bind(vars.mainMod .. " + Escape", hl.dsp.exec_cmd("swaync-client -C"))
