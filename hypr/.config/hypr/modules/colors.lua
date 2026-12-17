-- Accent colors: Noctalia palette in Noctalia mode, styles/colors.css otherwise.
local shell = require("modules.vars").shell
local ok, noctalia = pcall(require, "noctalia")

if ok and shell == "noctalia" then
	noctalia.apply_theme()
else
	local config = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
	local css = io.open(config .. "/styles/colors.css"):read("*a")
	local key = css:find("@define-color main-cyan", 1, true)
	local hash = css:find("#", key, true)
	local hex = css:sub(hash + 1, hash + 6)
	hl.config({
		general = {
			col = { active_border = "rgba(" .. hex .. "ee)" },
		},
	})
end
