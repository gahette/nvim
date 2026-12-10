vim.pack.add({
	{ src = "https://github.com/nvzone/showkeys" },
})

vim.cmd.packadd("showkeys")

require("showkeys").setup({
	position = "bottom-center",
	maxkeys = 3,
	show_count = true,

	winopts = {
		focusable = false,
		relative = "editor",
		style = "minimal",
		border = "single",
		height = 1,
		row = 1,
		col = 0,
	},
})

-- Active Showkeys après un court délai.
vim.defer_fn(function()
	vim.cmd("ShowkeysToggle")
end, 100)
