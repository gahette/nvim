vim.pack.add({
	{ src = "https://github.com/folke/trouble.nvim" },
})

-- Dépendances déjà déclarées dans ta configuration.
vim.cmd.packadd("nvim-web-devicons")
vim.cmd.packadd("todo-comments.nvim")

vim.cmd.packadd("trouble.nvim")

require("trouble").setup({
	focus = true,
})

-- Diagnostics de l'espace de travail
vim.keymap.set(
	"n",
	"<leader>xw",
	"<cmd>Trouble diagnostics toggle<CR>",
	{ desc = "Open trouble workspace diagnostics" }
)

-- Diagnostics du buffer courant
vim.keymap.set(
	"n",
	"<leader>xd",
	"<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
	{ desc = "Open trouble document diagnostics" }
)

-- Quickfix
vim.keymap.set("n", "<leader>xq", "<cmd>Trouble quickfix toggle<CR>", { desc = "Open trouble quickfix list" })

-- Location list
vim.keymap.set("n", "<leader>xl", "<cmd>Trouble loclist toggle<CR>", { desc = "Open trouble location list" })

-- TODO
vim.keymap.set("n", "<leader>xt", "<cmd>Trouble todo toggle<CR>", { desc = "Open todos in trouble" })
