-- =========================================================
-- MINI.NVIM
-- =========================================================

-- mini.nvim regroupe tous les modules utilisés ci-dessous : inutile
-- d'installer aussi mini.files / mini.surround / mini.trailspace /
-- mini.splitjoin séparément (deux copies du même module = conflit).
vim.pack.add({
	{ src = "https://github.com/echasnovski/mini.nvim" },
})

vim.cmd.packadd("mini.nvim")

-- =========================================================
-- MINI.FILES : EXPLORATEUR DE FICHIERS
-- =========================================================

local MiniFiles = require("mini.files")

MiniFiles.setup({
	mappings = {
		go_in = "<CR>",
		go_in_plus = "L",
		go_out = "-",
		go_out_plus = "H",
	},
})

vim.keymap.set("n", "<leader>ee", function()
	MiniFiles.open()
end, {
	desc = "Toggle mini file explorer",
})

vim.keymap.set("n", "<leader>ef", function()
	MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
	MiniFiles.reveal_cwd()
end, {
	desc = "Toggle into currently opened file",
})

-- =========================================================
-- MINI.SURROUND
-- =========================================================

require("mini.surround").setup({
	custom_surroundings = nil,

	highlight_duration = 300,

	mappings = {
		add = "sa",
		delete = "ds",
		find = "sf",
		find_left = "sF",
		highlight = "sh",
		replace = "ca",
		update_n_lines = "sn",

		suffix_last = "l",
		suffix_next = "n",
	},

	n_lines = 20,

	respect_selection_type = false,

	search_method = "cover",

	silent = false,
})

-- =========================================================
-- MINI.TRAILSPACE : SUPPRESSION DES ESPACES INUTILES
-- =========================================================

local miniTrailspace = require("mini.trailspace")

miniTrailspace.setup({
	only_in_normal_buffers = true,
})

vim.keymap.set("n", "<leader>cw", function()
	miniTrailspace.trim()
end, {
	desc = "Erase Whitespace",
})

-- Supprimer le surlignage lorsque le curseur bouge
vim.api.nvim_create_autocmd("CursorMoved", {
	pattern = "*",
	callback = function()
		require("mini.trailspace").unhighlight()
	end,
})

-- =========================================================
-- MINI.SPLITJOIN : DIVISER / JOINDRE LES ARGUMENTS
-- =========================================================

local miniSplitJoin = require("mini.splitjoin")

miniSplitJoin.setup({
	mappings = {
		toggle = "",
	},
})

vim.keymap.set({ "n", "x" }, "sj", function()
	miniSplitJoin.join()
end, {
	desc = "Join arguments",
})

vim.keymap.set({ "n", "x" }, "sk", function()
	miniSplitJoin.split()
end, {
	desc = "Split arguments",
})
