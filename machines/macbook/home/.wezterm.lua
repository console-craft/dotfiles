local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

config.color_scheme = "Gruvbox dark, soft (base16)"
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
config.colors = {
	cursor_bg = "#ffffff",
	selection_bg = "#7daea3",
	selection_fg = "#33302e",
}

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
