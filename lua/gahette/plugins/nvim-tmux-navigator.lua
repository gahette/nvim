vim.pack.add({
	{ src = "https://github.com/christoomey/vim-tmux-navigator" },
})

vim.cmd.packadd("vim-tmux-navigator")

vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", {
	desc = "Tmux: Navigate left",
})

vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", {
	desc = "Tmux: Navigate down",
})

vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", {
	desc = "Tmux: Navigate up",
})

vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", {
	desc = "Tmux: Navigate right",
})
