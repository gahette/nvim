-- =========================================================
-- NOICE.NVIM + NUI.NVIM + NVIM-NOTIFY
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/MunifTanjim/nui.nvim" },
	{ src = "https://github.com/rcarriga/nvim-notify" },
	{ src = "https://github.com/folke/noice.nvim" },
})

-- Activer les dépendances
vim.cmd.packadd("nui.nvim")
vim.cmd.packadd("nvim-notify")

-- nvim-cmp doit être installé et activé au préalable
vim.cmd.packadd("nvim-cmp")

-- Activer Noice
vim.cmd.packadd("noice.nvim")

-- =========================================================
-- NVIM-NOTIFY
-- =========================================================

vim.api.nvim_set_hl(0, "NotifyBackground", {
	bg = "#000000",
})

require("notify").setup({
	background_colour = "#000000",
})

-- =========================================================
-- NOICE
-- =========================================================

local noice = require("noice")

noice.setup({
	cmdline = {
		enabled = false,
		view = "cmdline_popup",

		format = {
			cmdline = {
				pattern = "",
				icon = "󱐌 :",
				lang = "vim",
			},
			help = {
				pattern = "^:%s*he?l?p?%s+",
				icon = " 󰮦 :",
			},
			search_down = {
				kind = "search",
				pattern = "^/",
				icon = "/",
				lang = "regex",
			},
			search_up = {
				kind = "search",
				pattern = "^%?",
				icon = "/",
				lang = "regex",
			},
			filter = {
				pattern = "^:%s*!",
				icon = " $ :",
				lang = "bash",
			},
			lua = {
				pattern = {
					"^:%s*lua%s+",
					"^:%s*lua%s*=%s*",
					"^:%s*=%s*",
				},
				icon = "  :",
				lang = "lua",
			},
			input = {
				view = "cmdline_input",
				icon = " 󰥻 :",
			},
		},
	},

	views = {
		popupmenu = {
			relative = "editor",
			position = {
				row = 8,
				col = "50%",
			},
			win_options = {
				winhighlight = {
					Normal = "Normal",
					FloatBorder = "DiagnosticInfo",
				},
			},
		},

		mini = {
			size = {
				width = "auto",
				height = "auto",
				max_height = 15,
			},
			position = {
				row = -2,
				col = "100%",
			},
		},
	},

	lsp = {
		progress = {
			enabled = true,
		},

		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
			["cmp.entry.get_documentation"] = true,
		},

		signature = {
			auto_open = {
				enabled = false,
			},
		},
	},

	routes = {
		{
			filter = {
				event = "msg_show",
				any = {
					{ find = "%d+L, %d+B" },
					{ find = "; after #%d+" },
					{ find = "; before #%d+" },
					{ find = "%d fewer lines" },
					{ find = "%d more lines" },
				},
			},
			opts = {
				skip = true,
			},
		},
	},

	messages = {
		enabled = false,
	},

	health = {
		checker = true,
	},

	popupmenu = {
		enabled = true,
		backend = "cmp",
	},

	signature = {
		enabled = true,
	},
})
