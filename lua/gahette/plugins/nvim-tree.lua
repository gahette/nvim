-- NvimTree désactivé
-- Remplacé temporairement par l'explorateur de Snacks.nvim

-- Pour réactiver NvimTree :
-- 1. Décommenter le bloc ci-dessous.
-- 2. Ajouter le plugin à vim.pack.add().

vim.pack.add({
	{ src = "https://github.com/nvim-tree/nvim-tree.lua" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
})

vim.cmd.packadd("nvim-web-devicons")

local nvimtree = require("nvim-tree")

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

nvimtree.setup({
	hijack_directories = {
		enable = false,
		auto_open = false,
	},

	view = {
		width = 35,
		relativenumber = true,
		side = "right",
	},

	renderer = {
		indent_markers = {
			enable = true,
		},
		icons = {
			glyphs = {
				folder = {
					arrow_closed = "→",
					arrow_open = "↓",
				},
			},
		},
	},

	actions = {
		open_file = {
			window_picker = {
				enable = false,
			},
		},
	},

	filters = {
		custom = { ".DS_Store" },
	},

	git = {
		ignore = false,
	},
})

-- Keymaps
vim.keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", {
	desc = "Toggle file explorer",
})

vim.keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", {
	desc = "Toggle file explorer on current file",
})

vim.keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", {
	desc = "Collapse file explorer",
})

vim.keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", {
	desc = "Refresh file explorer",
})
