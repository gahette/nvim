-- =========================================================
-- OIL.NVIM
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
})

-- Activer la dépendance
vim.cmd.packadd("nvim-web-devicons")

-- Activer Oil
vim.cmd.packadd("oil.nvim")

require("oil").setup({
	default_file_explorer = true,

	columns = {},

	keymaps = {
		["<C-h>"] = false,
		["<C-c>"] = false,
		["<M-h>"] = "actions.select_split",
		["q"] = "actions.close",
	},

	delete_to_trash = true,

	view_options = {
		show_hidden = true,
	},

	skip_confirm_for_simple_edits = true,
})

-- =========================================================
-- KEYMAPS
-- =========================================================

-- Ouvrir le répertoire parent dans la fenêtre courante
vim.keymap.set("n", "-", "<CMD>Oil<CR>", {
	desc = "Open parent directory",
})

-- Ouvrir le répertoire parent dans une fenêtre flottante
vim.keymap.set("n", "<leader>-", function()
	require("oil").toggle_float()
end, {
	desc = "Open parent directory in float",
})

-- =========================================================
-- AUTOCMDS
-- =========================================================

vim.api.nvim_create_autocmd("FileType", {
	pattern = "oil",
	callback = function()
		vim.opt_local.cursorline = true
	end,
})
