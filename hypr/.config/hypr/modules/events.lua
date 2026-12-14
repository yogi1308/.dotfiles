local vars = require("modules.vars")

-- on startup
hl.on("hyprland.start", function()
	hl.exec_cmd("hypridle & hyprsunset & playerctld & swayosd-server & hyprmoncfgd & mpd & clipse -listen & nectarlink-desktop --minimized &")
	hl.exec_cmd("~/.config/scripts/shell-switch start")
	hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark"')
	hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')
	hl.exec_cmd(vars.terminal, { workspace = "1 silent" })
	hl.exec_cmd(vars.browser, { workspace = "2 silent" })
end)

-- custom events
hl.on("monitor.added", function() -- restore the wallpaper when a monitor is connected (legacy only)
	if vars.shell == "legacy" then
		hl.exec_cmd("awww img " .. vars.wallpaper)
	end
end)

hl.on("window.open", function(w) -- maximize the first window on each workspace; later ones stay floating
	local ws = w.workspace
	if ws and not ws.special and #hl.get_workspace_windows(ws) == 1 and w.fullscreen == 0 then
		hl.dispatch(hl.dsp.window.fullscreen({ window = w, mode = "maximized", action = "set" }))
	end
end)
