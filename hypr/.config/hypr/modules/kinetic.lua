-- hypr-kinetic-scroll (local fork at ~/.dotfiles/hypr-kinetic-scroll)
hl.plugin.load((os.getenv("HOME") or "") .. "/.dotfiles/hypr-kinetic-scroll/dist/hypr-kinetic-scroll.so")

-- Options are registered on load and reset on every config reload, so apply
-- them from config.reloaded.
local function apply_kinetic_scroll_config()
	hl.config({
		plugin = {
			kinetic_scroll = {
				enabled = true,
				decel = 0.92,
				min_velocity = 0.01,
				interval_ms = 16,
				delta_multiplier = 3.5,
				disable_in_browser = false,
				stop_on_target_change = true,
				disabled_classes = "",
				stop_on_click = false,
				stop_on_focus = false,
				debug = false,
			},
		},
	})

	-- Opt-in per app. Layer surfaces (e.g. Noctalia's launcher) are matched by
	-- layer namespace instead of window class.
	if hl.plugin.kinetic_scroll then
		hl.plugin.kinetic_scroll.disable_default()
		hl.plugin.kinetic_scroll.enable("nectarlink")
		hl.plugin.kinetic_scroll.enable("dev.noctalia.Noctalia")
		hl.plugin.kinetic_scroll.enable("noctalia-panel")
	end
end

hl.on("config.reloaded", apply_kinetic_scroll_config)
