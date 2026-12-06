local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

local function gruvcraft_colors()
	local mode = wezterm.gui and wezterm.gui.get_appearance():find("Light") and "Light" or "Dark"
	local config_home = os.getenv("XDG_CONFIG_HOME") or (wezterm.home_dir .. "/.config")
	local theme = io.open(config_home .. "/gruvcraft/Gruvcraft " .. mode, "r")
	if not theme then
		return nil
	end

	local colors = { ansi = {}, brights = {} }
	for line in theme:lines() do
		local index, color = line:match("^palette%s*=%s*(%d+)=(#%x%x%x%x%x%x)$")
		if index then
			index = tonumber(index)
			if index < 8 then
				colors.ansi[index + 1] = color
			elseif index < 16 then
				colors.brights[index - 7] = color
			end
		end
		local key, surface = line:match("^(%a+)%s*=%s*(#%x%x%x%x%x%x)$")
		if key == "foreground" or key == "background" then
			colors[key] = surface
		end
	end
	theme:close()
	return colors
end

config.font = wezterm.font("JetBrains Mono")
config.font_size = 10
config.window_background_opacity = 1.00
config.window_decorations = "RESIZE"
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true
config.window_frame = {
	font_size = 12.0,
}
config.window_padding = { left = 5, right = 5, top = 5, bottom = 0 }
config.enable_kitty_keyboard = true
local terminal_colors = gruvcraft_colors()
if not terminal_colors then
	config.color_scheme = "Gruvbox dark, soft (base16)"
end
config.colors = terminal_colors or {}
config.colors.cursor_bg = "#ffffff"
config.colors.selection_bg = "#7daea3"
config.colors.selection_fg = "#33302e"

config.disable_default_key_bindings = true

config.keys = {
	-- Command Palette
	{ mods = "CTRL|ALT|CMD", key = " ", action = act.ActivateCommandPalette },

	-- Copy / Paste
	{ mods = "SUPER", key = "c", action = act.CopyTo("Clipboard") },
	{ mods = "SUPER", key = "v", action = act.PasteFrom("Clipboard") },
	{ mods = "CTRL|SHIFT", key = "c", action = act.CopyTo("ClipboardAndPrimarySelection") },
	{ mods = "CTRL|SHIFT", key = "v", action = act.PasteFrom("Clipboard") },
}

return config
