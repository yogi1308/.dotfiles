local function read_shell()
	local dir = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
	local f = io.open(dir .. "/shell-profile", "r")
	if f then
		local s = f:read("*l")
		f:close()
		if s == "legacy" or s == "noctalia" or s == "quickshell" then
			return s
		end
	end
	return "legacy"
end

return {
    terminal = "kitty",
    fileManager = "thunar",
    menu = 'rofi -show combi -modes "combi,calc,run,powermenu:rofi-power-menu,"',
    browser = "xdg-open https://",
    wallpaper = "~/.dotfiles/backgrounds/.config/backgrounds/bg_edited.jpg",
    mainMod = "SUPER",
    shell = read_shell(),
}
