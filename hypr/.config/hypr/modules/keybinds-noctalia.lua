-- Shell-specific keybinds for Noctalia.
-- Loaded when ~/.config/shell-profile is "noctalia".
local vars = require("modules.vars")

-- App launcher
hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
-- Emoji picker (launcher provider)
hl.bind(vars.mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher /emo"))
-- Clipboard history
hl.bind(vars.mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
-- Lock screen
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("noctalia msg session lock"))
-- Session menu (logout/reboot/shutdown)
hl.bind(vars.mainMod .. " + M", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))
-- Dismiss notifications
hl.bind(vars.mainMod .. " + Escape", hl.dsp.exec_cmd("noctalia msg notification-clear-active"))
-- Reload shell config
hl.bind(vars.mainMod .. " + ALT + R", hl.dsp.exec_cmd("noctalia msg config-reload"))
-- Toggle bar visibility
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("noctalia msg bar-toggle"))
-- Toggle idle inhibitor (caffeine)
hl.bind(vars.mainMod .. " + SHIFT + I", hl.dsp.exec_cmd("noctalia msg caffeine-toggle"))
