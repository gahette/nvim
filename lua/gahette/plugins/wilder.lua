vim.pack.add({
	{ src = "https://github.com/gelguy/wilder.nvim" },
	{ src = "https://github.com/romgrk/fzy-lua-native" },
})

-- Dépendance déjà présente dans ta configuration.
vim.cmd.packadd("nvim-web-devicons")

vim.cmd.packadd("fzy-lua-native")
vim.cmd.packadd("wilder.nvim")

-- Désactiver le backend Python.
vim.g.wilder_use_python = 0

local wilder = require("wilder")

wilder.setup({
	modes = { ":", "/", "?" },
})

wilder.set_option(
	"renderer",
	wilder.popupmenu_renderer(wilder.popupmenu_border_theme({
		min_width = "20%",
		max_height = "15%",
		reverse = 0,

		-- Highlighter 100 % Lua.
		highlighter = wilder.lua_fzy_highlighter(),

		highlights = {
			default = wilder.make_hl("WilderPopupMenu", "Pmenu", {
				{ a = 1 },
				{ a = 1 },
				{ background = "#1E212B" },
			}),

			accent = wilder.make_hl("WilderAccent", "Pmenu", {
				{ a = 1 },
				{ a = 1 },
				{
					foreground = "#58FFD6",
					background = "#1e1e2e",
				},
			}),
		},

		border = "single",
	}))
)
