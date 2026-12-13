local vars = require("modules.vars")

-- apps
hl.bind(vars.mainMod .. " + RETURN", hl.dsp.exec_cmd(vars.terminal))
hl.bind(vars.mainMod .. " + E", hl.dsp.exec_cmd(vars.fileManager))
hl.bind(vars.mainMod .. " + W", hl.dsp.exec_cmd(vars.browser))
hl.bind(vars.mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(vars.terminal .. " yazi"))
hl.bind(vars.mainMod .. " + O", hl.dsp.exec_cmd(vars.terminal .. " opencode"))
hl.bind(vars.mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("gtk-launch nmtui.desktop"))
hl.bind(vars.mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(vars.terminal .. ' --class "bluetui" -e bluetui'))

-- rofi
hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("pkill rofi || " .. vars.menu))
hl.bind(vars.mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("pkill rofi || rofimoji"))
hl.bind(
	vars.mainMod .. " + CTRL + SPACE",
	hl.dsp.exec_cmd("pkill rofi || ~/.config/rofi-hyprland-keybinds-cheatsheet/rofi_keybinds.sh")
)

-- windows
hl.bind(vars.mainMod .. " + C", hl.dsp.window.close())
hl.bind(vars.mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(vars.mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(vars.mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- focus
hl.bind(vars.mainMod .. " + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind(vars.mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind(vars.mainMod .. " + UP", hl.dsp.focus({ direction = "up" }))
hl.bind(vars.mainMod .. " + DOWN", hl.dsp.focus({ direction = "down" }))

-- swap
hl.bind(vars.mainMod .. " + SHIFT + LEFT", hl.dsp.window.swap({ direction = "l" }))
hl.bind(vars.mainMod .. " + SHIFT + RIGHT", hl.dsp.window.swap({ direction = "r" }))
hl.bind(vars.mainMod .. " + SHIFT + UP", hl.dsp.window.swap({ direction = "u" }))
hl.bind(vars.mainMod .. " + SHIFT + DOWN", hl.dsp.window.swap({ direction = "d" }))

-- resize
hl.bind(vars.mainMod .. " + CTRL + RIGHT", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
hl.bind(vars.mainMod .. " + CTRL + LEFT", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
hl.bind(vars.mainMod .. " + CTRL + UP", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
hl.bind(vars.mainMod .. " + CTRL + DOWN", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })

-- mouse
hl.bind(vars.mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(vars.mainMod .. " + mouse:273", hl.dsp.window.resize())

-- workspaces
hl.bind(vars.mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(vars.mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(vars.mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(vars.mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(vars.mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(vars.mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(vars.mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(vars.mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(vars.mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(vars.mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(vars.mainMod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(vars.mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(vars.mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(vars.mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(vars.mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(vars.mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(vars.mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(vars.mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(vars.mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(vars.mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(vars.mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(vars.mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- screenshots
-- Take a screenshot, then notify; clicking the notification opens it in satty.
local function screenshot(mode)
	return [[f="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d-%H%M%S)_hyprshot.png"; hyprshot -s -z -m ]]
		.. mode
		.. [[ -o "$HOME/Pictures/Screenshots" -f "${f##*/}" || true; for i in $(seq 50); do [ -f "$f" ] && break; sleep 0.1; done; [ -f "$f" ] || exit 0; sleep 0.1; [ "$(notify-send -a Hyprshot -i "$f" -t 10000 -A "default=Edit in Satty" "Screenshot saved" "Click to open in Satty")" = default ] && exec satty --filename "$f"]]
end

hl.bind("PRINT", hl.dsp.exec_cmd(screenshot("region")))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd(screenshot("window")))
hl.bind("CTRL + SHIFT + PRINT", hl.dsp.exec_cmd(screenshot("output")))

-- recording
hl.bind(
	vars.mainMod .. " + R",
	hl.dsp.exec_cmd(
		'pkill -x wl-screenrec && notify-send "Recording" "Stopped and saved" || (wl-screenrec -g "$(slurp)" -f ~/Videos/"Screen Recordings"/"Screen Recording $(date +%Y-%m-%d_%H-%M-%S).mp4" --low-power on --ffmpeg-encoder-options "rc_mode=CQP")'
	)
)
hl.bind(
	vars.mainMod .. " + SHIFT + R",
	hl.dsp.exec_cmd(
		'pkill -x wl-screenrec && notify-send "Recording" "Stopped and saved" || (wl-screenrec -o eDP-1 -f ~/Videos/"Screen Recordings"/"Screen Recording $(date +%Y-%m-%d_%H-%M-%S).mp4" --low-power on --ffmpeg-encoder-options "rc_mode=CQP")'
	)
)


-- media
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; swayosd-client --output-volume +1"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; swayosd-client --output-volume -1"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true })
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd(
		'wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && (wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && swayosd-client --custom-message "Microphone" --custom-icon "source-volume-muted-symbolic" || swayosd-client --custom-message "Microphone" --custom-icon "source-volume-high-symbolic")'
	),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness +5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -5"), { locked = true, repeating = true })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(
	"Caps_Lock",
	hl.dsp.exec_cmd(
		'sleep 0.2 && (cat /sys/class/leds/*capslock*/brightness | grep -q 1 && swayosd-client --custom-message "Caps Lock On" --custom-icon "caps-lock-on" || swayosd-client --custom-message "Caps Lock Off" --custom-icon "capslock-disabled-symbolic")'
	),
	{ locked = true }
)


-- custom keybinds
hl.bind(vars.mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("pkill clipse || " .. vars.terminal .. " --class clipse -e 'clipse'"))
hl.bind(vars.mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/text-extractor.sh"))
hl.bind(vars.mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(vars.mainMod .. " + D", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/show-desktop.sh"))

hl.bind(
	vars.mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("hyprlock"))
hl.bind(vars.mainMod .. " + SHIFT + I", hl.dsp.exec_cmd("pkill -f '^sleep 100000000' && notify-send 'nosleep OFF' || (systemd-inhibit --what=sleep:idle:handle-lid-switch sleep 100000000 & notify-send 'nosleep ON'); pkill -RTMIN+8 waybar"))
hl.bind(vars.mainMod .. " + ALT + R", hl.dsp.exec_cmd("killall waybar && waybar &"))
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("pkill -USR1 waybar &"))
hl.bind(vars.mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("~/.config/rofi/shell-menu.sh"))
hl.bind(vars.mainMod .. " + Escape", hl.dsp.exec_cmd("swaync-client -C"))
