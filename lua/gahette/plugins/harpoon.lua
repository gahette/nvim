-- =========================================================
-- HARPOON 2
-- =========================================================

-- vim.pack utilise `version` pour choisir une branche/tag/commit.
-- La branche stable de Harpoon 2 est `harpoon2` (le `master` est l'ancienne API).
vim.pack.add({
	{
		src = "https://github.com/ThePrimeagen/harpoon",
		name = "harpoon",
		version = "harpoon2",
	},
})

-- Dépendances
vim.cmd.packadd("plenary.nvim")
vim.cmd.packadd("telescope.nvim")
vim.cmd.packadd("harpoon")

local harpoon = require("harpoon")

harpoon:setup({
	global_settings = {
		save_on_toggle = true,
		save_on_change = true,
	},
})

-- =========================================================
-- KEYMAPS
-- =========================================================

-- Ajouter le fichier courant
vim.keymap.set("n", "<leader>a", function()
	harpoon:list():add()
end, { desc = "Harpoon: Add file" })

-- Menu rapide
vim.keymap.set("n", "<C-e>", function()
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon: Toggle quick menu" })

-- Fichiers marqués
vim.keymap.set("n", "<C-y>", function()
	harpoon:list():select(1)
end, { desc = "Harpoon: Select file 1" })

vim.keymap.set("n", "<C-i>", function()
	harpoon:list():select(2)
end, { desc = "Harpoon: Select file 2" })

vim.keymap.set("n", "<C-n>", function()
	harpoon:list():select(3)
end, { desc = "Harpoon: Select file 3" })

vim.keymap.set("n", "<C-s>", function()
	harpoon:list():select(4)
end, { desc = "Harpoon: Select file 4" })

-- Fichiers précédent / suivant
vim.keymap.set("n", "<C-S-P>", function()
	harpoon:list():prev()
end, { desc = "Harpoon: Previous file" })

vim.keymap.set("n", "<C-S-N>", function()
	harpoon:list():next()
end, { desc = "Harpoon: Next file" })
