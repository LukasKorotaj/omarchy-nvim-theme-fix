local themes = {
	{ repo = "catppuccin/nvim", name = "catppuccin" },
	{ repo = "catppuccin/nvim", name = "catppuccin-latte" },
	{ repo = "neanias/everforest-nvim", name = "everforest" },
	{ repo = "ellisonleao/gruvbox.nvim", name = "gruvbox" },
	{ repo = "rebelot/kanagawa.nvim", name = "kanagawa" },
	{ repo = "tahayvr/matteblack.nvim", name = "matteblack" },
	{ repo = "shaunsingh/nord.nvim", name = "nord" },
	{ repo = "ribru17/bamboo.nvim", name = "bamboo" },
	{ repo = "rose-pine/neovim", name = "rose-pine" },
	{ repo = "folke/tokyonight.nvim", name = "tokyonight" },
	{ repo = "gthelding/monokai-pro.nvim", name = "monokai-pro-ristretto" },
}

local theme_file = vim.fn.expand("$HOME/.config/nvim/lua/config/theme.txt")

local current_theme = ""
local theme_mode = ""

local f = io.open(theme_file, "r")
if f then
	current_theme = f:read("*l")
	theme_mode = f:read("*l")
	f:close()
end

local plugin_specs = {}
for _, theme in ipairs(themes) do
	table.insert(plugin_specs, {
		theme.repo,
		name = theme.name,
		lazy = false, -- install all themes immediately
		priority = 1000,
		config = function()
			-- only run config for the currently selected theme
			if theme.name == current_theme then
				if theme.config then
					theme.config()
				end
				vim.cmd.colorscheme(theme.name)
				vim.o.background = theme_mode or "dark"
			end
		end,
	})
end

return plugin_specs
