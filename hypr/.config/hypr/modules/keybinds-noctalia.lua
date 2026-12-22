-- Shell-specific keybinds for Noctalia.
-- Loaded when ~/.config/shell-profile is "noctalia".
local vars = require("modules.vars")

-- App launcher
hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"), { description = "App launcher" })
-- Control Center
hl.bind(vars.mainMod .. " + SHIFT + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"), { description = "Control Center" })
-- Noctalia settings menu
hl.bind(vars.mainMod .. "+comma", hl.dsp.exec_cmd("noctalia msg settings-toggle"), { description = "Noctalia settings" })
-- Emoji picker (launcher provider)
hl.bind(vars.mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher /emo"), { description = "Emoji picker" })
-- Clipboard history
hl.bind(vars.mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"), { description = "Clipboard history" })
-- Lock screen
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("noctalia msg session lock"), { description = "Lock screen" })
-- Session menu (logout/reboot/shutdown)
hl.bind(vars.mainMod .. " + M", hl.dsp.exec_cmd("noctalia msg panel-toggle session"), { description = "Session menu" })
-- Dismiss notifications
hl.bind(vars.mainMod .. " + Escape", hl.dsp.exec_cmd("noctalia msg notification-clear-active"), { description = "Dismiss notifications" })
-- Reload shell config
hl.bind(vars.mainMod .. " + ALT + R", hl.dsp.exec_cmd("noctalia msg config-reload"), { description = "Reload shell config" })
-- Toggle bar reserve_space + auto_hide + background_opacity (0 hidden / 1 visible) + margins (0 visible / 2 when auto_hide=true and reserve_space=false; persistent, via config-set; see scripts/noctalia-toggle-bar.sh)
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("~/.config/scripts/noctalia-toggle-bar.sh"), { description = "Toggle bar" })
-- Toggle idle inhibitor (caffeine)
hl.bind(vars.mainMod .. " + SHIFT + I", hl.dsp.exec_cmd("noctalia msg caffeine-toggle"), { description = "Toggle idle inhibitor" })
-- Cycle Through Tabs
hl.bind("ALT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher hold"), { description = "Cycle tabs" })
-- Cycle Through Tabs (Reverse)
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher hold reverse"), { description = "Cycle tabs reverse" })


-- Keybind cheatsheet
hl.bind(
	vars.mainMod .. " + CTRL + SPACE",
	hl.dsp.exec_cmd("noctalia msg panel-toggle kenn/keybind-cheatsheet:cheatsheet"),
	{ description = "Keybind cheatsheet" }
)

-- media
-- Volume up
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; noctalia msg volume-up 1"),
	{ locked = true, repeating = true, description = "Volume up" }
)
-- Volume down
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; noctalia msg volume-down 1"),
	{ locked = true, repeating = true, description = "Volume down" }
)
-- Mute volume
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"), { locked = true, description = "Mute volume" })
-- Mute microphone
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("noctalia msg mic-mute"), { locked = true, repeating = true, description = "Mute microphone" })
-- Brightness up (Noctalia's default step is 5%)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"), { locked = true, repeating = true, description = "Brightness up" })
-- Brightness down
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"), { locked = true, repeating = true, description = "Brightness down" })


-- screenshots
-- Screenshot (region)
hl.bind("PRINT", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "Screenshot region" })
-- Screenshot (window)
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("noctalia msg screenshot-window"), { description = "Screenshot window" })
-- Screenshot (output)
hl.bind("CTRL + SHIFT + PRINT", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"), { description = "Screenshot output" })


-- Color picker
hl.bind(vars.mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("noctalia msg plugin oldirtty/color_picker:service all pick"), { description = "Color picker" })
