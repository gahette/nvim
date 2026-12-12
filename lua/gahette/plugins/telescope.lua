vim.pack.add({
	{
		src = "https://github.com/nvim-telescope/telescope.nvim",
		version = "master",
	},
	{ src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
	{ src = "https://github.com/andrew-george/telescope-themes" },
})

-- Dépendances déjà déclarées dans ta configuration.
vim.cmd.packadd("plenary.nvim")
vim.cmd.packadd("nvim-web-devicons")

vim.cmd.packadd("telescope.nvim")
vim.cmd.packadd("telescope-fzf-native.nvim")
vim.cmd.packadd("telescope-themes")

local telescope = require("telescope")
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")

-- Chargement des extensions
telescope.load_extension("fzf")
telescope.load_extension("themes")

telescope.setup({
	defaults = {
		path_display = { "smart" },

		mappings = {
			i = {
				["<C-k>"] = actions.move_selection_previous,
				["<C-j>"] = actions.move_selection_next,
			},
		},
	},

	extensions = {
		themes = {
			enable_previewer = true,
			enable_live_preview = true,

			-- Le chemin par défaut de l'extension est déjà
			-- <config>/lua/current-theme.lua, on le laisse tel quel.
			persist = {
				enabled = true,
			},
		},
	},
})

-- Keymaps
vim.keymap.set("n", "<leader>pr", "<cmd>Telescope oldfiles<CR>", {
	desc = "Fuzzy find recent files",
})

vim.keymap.set("n", "<leader>pWs", function()
	local word = vim.fn.expand("<cWORD>")
	builtin.grep_string({ search = word })
end, {
	desc = "Find Connected Words under cursor",
})

vim.keymap.set("n", "<leader>tS", "<cmd>Telescope themes<CR>", {
	noremap = true,
	silent = true,
	desc = "Theme Switcher (persist)",
})
