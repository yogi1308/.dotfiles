-- window rules

-- float all windows by default
hl.window_rule({
	match = {
		class = ".*",
	},
	float = true,
    size = "1000 600"
})

hl.window_rule({
	name = "suppress-maximize-events",
	match = {
		class = ".*",
	},
	-- Ignore maximize requests from all apps. You'll probably like this.
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	-- Fix some dragging issues with XWayland
	no_focus = true,
})


-- custom sized windows
hl.window_rule({ match = { class = "clipse" }, float = true, size = "800 400" })
hl.window_rule({ match = { class = "bluetui" }, float = true, size = "800 400" })
hl.window_rule({ match = { class = "nmtui" }, float = true, size = "800 400" })
hl.window_rule({ match = { class = "org.gnome.NautilusPreviewer" }, float = true, center = true, size = "800 65%" }) -- Sushi previews from Thunar

-- layer rules
hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, blur_popups = true, ignore_alpha = 0.5, xray = true })
hl.layer_rule({ match = { namespace = "swaync-notification-window" }, blur = true, ignore_alpha = 0.5 })
