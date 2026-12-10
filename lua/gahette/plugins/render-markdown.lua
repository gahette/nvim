vim.pack.add({
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
})

-- Dépendances : à déclarer ici uniquement si elles ne sont
-- pas déjà installées et déclarées dans un autre fichier.
vim.cmd.packadd("nvim-treesitter")
vim.cmd.packadd("nvim-web-devicons")
vim.cmd.packadd("render-markdown.nvim")

-- Force Treesitter pour les buffers Markdown.
vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
		vim.treesitter.start()
	end,
})

require("render-markdown").setup({
	restart_highlighter = true,

	heading = {
		sign = false,
		icons = { "󰎤 ", "󰎧 ", "󰎪 ", "󰎭 ", "󰎱 ", "󰎳 " },
		backgrounds = {
			"Headline1Bg",
			"Headline2Bg",
			"Headline3Bg",
			"Headline4Bg",
			"Headline5Bg",
			"Headline6Bg",
		},
		foregrounds = {
			"Headline1Fg",
			"Headline2Fg",
			"Headline3Fg",
			"Headline4Fg",
			"Headline5Fg",
			"Headline6Fg",
		},
	},

	code = {
		sign = false,
		width = "block",
		right_pad = 1,
	},

	bullet = {
		enabled = true,
	},

	checkbox = {
		enabled = true,
		unchecked = {
			icon = "   󰄱 ",
			highlight = "RenderMarkdownUnchecked",
			scope_highlight = nil,
		},
		checked = {
			icon = "   󰱒 ",
			highlight = "RenderMarkdownChecked",
			scope_highlight = nil,
		},
	},
})
