vim.pack.add({
	{ src = "https://github.com/mbbill/undotree" },
})

vim.cmd.packadd("undotree")

vim.keymap.set("n", "<leader>u", "<cmd>UndotreeToggle<CR>", {
	desc = "Toggle UndoTree",
})
