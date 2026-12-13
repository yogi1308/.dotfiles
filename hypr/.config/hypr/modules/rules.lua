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
hl.window_rule({ match = { class = "Zen Browser" }, float = true, size = "" })
hl.window_rule({ match = { title = ".*OnePlus Nord 5.*" }, float = true, size = "", move = "monitor_w-window_w-5 monitor_h-window_h-5" })
hl.window_rule({ match = { class = "org.gnome.NautilusPreviewer" }, float = true, center = true, size = "" }) -- Sushi previews from Thunar

-- per-app scroll speed (overrides the global input scroll factors)
hl.window_rule({ match = { class = "nectarlink" }, scroll_touchpad = 1.0, scroll_mouse = 1.0 })

-- layer rules
hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, blur_popups = true, ignore_alpha = 0.5, xray = true })
hl.layer_rule({ match = { namespace = "swaync-control-center" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "swaync-notification-window" }, blur = true, ignore_alpha = 0.5 })
