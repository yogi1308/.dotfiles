local vars = require("modules.vars")

-- apps
-- Open terminal
hl.bind(vars.mainMod .. " + RETURN", hl.dsp.exec_cmd(vars.terminal), { description = "Open terminal" })
-- Open file manager
hl.bind(vars.mainMod .. " + E", hl.dsp.exec_cmd(vars.fileManager), { description = "Open file manager" })
-- Open browser
hl.bind(vars.mainMod .. " + W", hl.dsp.exec_cmd(vars.browser), { description = "Open browser" })
-- Yazi file manager
hl.bind(vars.mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(vars.terminal .. " yazi"), { description = "Yazi file manager" })
-- OpenCode
hl.bind(vars.mainMod .. " + O", hl.dsp.exec_cmd(vars.terminal .. " opencode"), { description = "OpenCode" })
-- Network manager (nmtui)
hl.bind(vars.mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("gtk-launch nmtui.desktop"), { description = "Network manager" })
-- Bluetooth manager (bluetui)
hl.bind(vars.mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(vars.terminal .. ' --class "bluetui" -e bluetui'), { description = "Bluetooth manager" })


-- windows
-- Close window
hl.bind(vars.mainMod .. " + C", hl.dsp.window.close(), { description = "Close window" })
-- Toggle floating
hl.bind(vars.mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
-- Toggle pseudo tiling
hl.bind(vars.mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Toggle pseudo tiling" })
-- Toggle split
hl.bind(vars.mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle split" })


-- focus
-- Focus left
hl.bind(vars.mainMod .. " + LEFT", hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
-- Focus right
hl.bind(vars.mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
-- Focus up
hl.bind(vars.mainMod .. " + UP", hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
-- Focus down
hl.bind(vars.mainMod .. " + DOWN", hl.dsp.focus({ direction = "down" }), { description = "Focus down" })


-- swap
-- Swap window left
hl.bind(vars.mainMod .. " + SHIFT + LEFT", hl.dsp.window.swap({ direction = "l" }), { description = "Swap window left" })
-- Swap window right
hl.bind(vars.mainMod .. " + SHIFT + RIGHT", hl.dsp.window.swap({ direction = "r" }), { description = "Swap window right" })
-- Swap window up
hl.bind(vars.mainMod .. " + SHIFT + UP", hl.dsp.window.swap({ direction = "u" }), { description = "Swap window up" })
-- Swap window down
hl.bind(vars.mainMod .. " + SHIFT + DOWN", hl.dsp.window.swap({ direction = "d" }), { description = "Swap window down" })


-- resize
-- Resize right
hl.bind(
	vars.mainMod .. " + CTRL + RIGHT",
	hl.dsp.window.resize({ x = 10, y = 0, relative = true }),
	{ repeating = true, description = "Resize right" }
)
-- Resize left
hl.bind(
	vars.mainMod .. " + CTRL + LEFT",
	hl.dsp.window.resize({ x = -10, y = 0, relative = true }),
	{ repeating = true, description = "Resize left" }
)
-- Resize up
hl.bind(vars.mainMod .. " + CTRL + UP", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true, description = "Resize up" })
-- Resize down
hl.bind(
	vars.mainMod .. " + CTRL + DOWN",
	hl.dsp.window.resize({ x = 0, y = 10, relative = true }),
	{ repeating = true, description = "Resize down" }
)


-- mouse
-- Drag window (mouse)
hl.bind(vars.mainMod .. " + mouse:272", hl.dsp.window.drag(), { description = "Drag window (mouse)" })
-- Resize window (mouse)
hl.bind(vars.mainMod .. " + mouse:273", hl.dsp.window.resize(), { description = "Resize window (mouse)" })


-- workspaces
-- Go to workspace 1
hl.bind(vars.mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }), { description = "Go to workspace 1" })
-- Go to workspace 2
hl.bind(vars.mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }), { description = "Go to workspace 2" })
-- Go to workspace 3
hl.bind(vars.mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }), { description = "Go to workspace 3" })
-- Go to workspace 4
hl.bind(vars.mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }), { description = "Go to workspace 4" })
-- Go to workspace 5
hl.bind(vars.mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }), { description = "Go to workspace 5" })
-- Go to workspace 6
hl.bind(vars.mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }), { description = "Go to workspace 6" })
-- Go to workspace 7
hl.bind(vars.mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }), { description = "Go to workspace 7" })
-- Go to workspace 8
hl.bind(vars.mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }), { description = "Go to workspace 8" })
-- Go to workspace 9
hl.bind(vars.mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }), { description = "Go to workspace 9" })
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
end, { description = "Go to last workspace" })
-- Next workspace
hl.bind(vars.mainMod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })
-- Previous workspace
hl.bind(vars.mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })


-- Move window to workspace 1
hl.bind(vars.mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }), { description = "Move window to workspace 1" })
-- Move window to workspace 2
hl.bind(vars.mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }), { description = "Move window to workspace 2" })
-- Move window to workspace 3
hl.bind(vars.mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }), { description = "Move window to workspace 3" })
-- Move window to workspace 4
hl.bind(vars.mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }), { description = "Move window to workspace 4" })
-- Move window to workspace 5
hl.bind(vars.mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }), { description = "Move window to workspace 5" })
-- Move window to workspace 6
hl.bind(vars.mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }), { description = "Move window to workspace 6" })
-- Move window to workspace 7
hl.bind(vars.mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }), { description = "Move window to workspace 7" })
-- Move window to workspace 8
hl.bind(vars.mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }), { description = "Move window to workspace 8" })
-- Move window to workspace 9
hl.bind(vars.mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }), { description = "Move window to workspace 9" })
-- Move window to last workspace
hl.bind(vars.mainMod .. " + SHIFT + 0", function()
	local last = last_workspace()
	if last > 0 then
		hl.dispatch(hl.dsp.window.move({ workspace = last }))
	end
end, { description = "Move window to last workspace" })


-- recording
-- Toggle recording (region)
hl.bind(
	vars.mainMod .. " + R",
	hl.dsp.exec_cmd(
		'pkill -x wl-screenrec && notify-send "Recording" "Stopped and saved" || (wl-screenrec -g "$(slurp)" -f ~/Videos/"Screen Recordings"/"Screen Recording $(date +%Y-%m-%d_%H-%M-%S).mp4" --low-power on --ffmpeg-encoder-options "rc_mode=CQP")'
	),
	{ description = "Toggle recording (region)" }
)
-- Toggle recording (screen)
hl.bind(
	vars.mainMod .. " + SHIFT + R",
	hl.dsp.exec_cmd(
		'pkill -x wl-screenrec && notify-send "Recording" "Stopped and saved" || (wl-screenrec -o eDP-1 -f ~/Videos/"Screen Recordings"/"Screen Recording $(date +%Y-%m-%d_%H-%M-%S).mp4" --low-power on --ffmpeg-encoder-options "rc_mode=CQP")'
	),
	{ description = "Toggle recording (screen)" }
)


-- Play/pause media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
-- Play/pause media
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
-- Next track
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Next track" })
-- Previous track
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Previous track" })



-- custom keybinds
-- Extract text (OCR)
hl.bind(
	vars.mainMod .. " + SHIFT + T",
	hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/text-extractor.sh"),
	{ description = "Extract text (OCR)" }
)
-- Show desktop
hl.bind(vars.mainMod .. " + D", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/scripts/show-desktop.sh"), { description = "Show desktop" })


-- Shell menu (rofi)
hl.bind(vars.mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("~/.config/rofi/shell-menu.sh"), { description = "Shell menu" })

-- Play Next
hl.bind(
	vars.mainMod .. " + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("playerctl next"),
	{ locked = true, repeating = false, description = "Play Next" }
)
-- Pause/Play
hl.bind(
	vars.mainMod .. " + XF86AudioLowerVolume",
	hl.dsp.exec_cmd("playerctl play-pause"),
	{ locked = true, repeating = false, description = "Pause/Resume" }
)
-- Play Previous
hl.bind(vars.mainMod .. " + XF86AudioMute", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Play Previous" })
