vim.pack.add({
	{ src = "https://github.com/kevinhwang91/promise-async" },
	{ src = "https://github.com/kevinhwang91/nvim-ufo" },
})

vim.cmd.packadd("promise-async")
vim.cmd.packadd("nvim-ufo")

local ufo = require("ufo")

ufo.setup({
	-- Treesitter n'est pas obligatoire.
	-- UFO utilise les fichiers queries/<lang>/folds.scm.
	provider_selector = function(_, _, _)
		return { "treesitter", "indent" }
	end,

	-- Désactive le délai de surbrillance après ouverture.
	open_fold_hl_timeout = 0,
})

vim.o.foldenable = true
vim.o.foldcolumn = "0"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99

-- Raccourcis de pliage
vim.keymap.set("n", "zR", ufo.openAllFolds, {
	desc = "UFO: Open all folds",
})

vim.keymap.set("n", "zM", ufo.closeAllFolds, {
	desc = "UFO: Close all folds",
})
