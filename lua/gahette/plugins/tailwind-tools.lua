vim.pack.add({
	-- Coloration des suggestions Tailwind dans nvim-cmp
	{ src = "https://github.com/roobert/tailwindcss-colorizer-cmp.nvim" },

	-- Tri automatique des classes Tailwind
	{ src = "https://github.com/y3owk1n/tailwind-autosort.nvim" },
})

-- Dépendance déjà présente dans ta configuration
vim.cmd.packadd("nvim-treesitter")

vim.cmd.packadd("tailwindcss-colorizer-cmp.nvim")
vim.cmd.packadd("tailwind-autosort.nvim")

-- Configuration du tri automatique
require("tailwind-autosort").setup({
	on_save_enabled = true,

	filetypes = {
		"html",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"jsx",
		"tsx",
		"vue",
		"svelte",
		"astro",
	},
})

-- Commande manuelle de tri
vim.api.nvim_create_user_command("TailwindSort", function()
	require("tailwind-autosort").sort()
end, {})
