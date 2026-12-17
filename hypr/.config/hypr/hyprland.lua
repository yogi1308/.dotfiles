local vars = require("modules.vars")
require("modules.animations")
require("modules.env")
require("modules.options")
require("modules.keybinds")

-- Shell-specific keybinds, selected by ~/.config/shell-profile.
local shell_binds = {
	noctalia = "keybinds-noctalia.lua",
	quickshell = "keybinds-legacy.lua",
}
local bind_file = shell_binds[vars.shell] or "keybinds-legacy.lua"
local modules_dir = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr/modules/"
dofile(modules_dir .. bind_file)

require("modules.rules")
require("modules.events")
require("modules.kinetic")


-- Keep last: accent colors per shell profile (Noctalia palette or styles/colors.css).
require("modules.colors")

-- Added by hyprmoncfg: its generated monitor rules load last, so nothing before this can override the applied layout.
do local path = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr/hyprmoncfg-monitors.lua"; local file = io.open(path, "r"); if file then file:close(); dofile(path) end end




-- For Noctalia Color templates
require("noctalia").apply_theme()
