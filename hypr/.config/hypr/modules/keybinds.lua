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
hl.bind(
	vars.mainMod .. " + CTRL + RIGHT",
	hl.dsp.window.resize({ x = 10, y = 0, relative = true }),
	{ repeating = true }
)
-- Resize left
hl.bind(
	vars.mainMod .. " + CTRL + LEFT",
	hl.dsp.window.resize({ x = -10, y = 0, relative = true }),
	{ repeating = true }
)
-- Resize up
hl.bind(vars.mainMod .. " + CTRL + UP", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
-- Resize down
hl.bind(
	vars.mainMod .. " + CTRL + DOWN",
	hl.dsp.window.resize({ x = 0, y = 10, relative = true }),
	{ repeating = true }
)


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
-- Highest existing (non-special) workspace id, evaluated at bind press time
local function last_workspace()
	local last = 0
	for _, workspace in ipairs(hl.get_workspaces()) do
		if not workspace.special and workspace.id > last then
			last = workspace.id
		end
	end
	return last
end

-- Go to last workspace
hl.bind(vars.mainMod .. " + 0", function()
	local last = last_workspace()
	if last > 0 then
		hl.dispatch(hl.dsp.focus({ workspace = last }))
	end
end)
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
-- Move window to last workspace
hl.bind(vars.mainMod .. " + SHIFT + 0", function()
	local last = last_workspace()
	if last > 0 then
		hl.dispatch(hl.dsp.window.move({ workspace = last }))
	end
end)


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


-- Play/pause media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- Play/pause media
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- Next track
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
-- Previous track
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })



-- custom keybinds
-- Extract text (OCR)
hl.bind(vars.mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/text-extractor.sh"))
-- Show desktop
hl.bind(vars.mainMod .. " + D", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/show-desktop.sh"))


-- Shell menu (rofi)
hl.bind(vars.mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("~/.config/rofi/shell-menu.sh"))
