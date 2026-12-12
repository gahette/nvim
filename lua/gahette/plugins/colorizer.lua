-- =========================================================
-- NVIM-COLORIZER
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/catgoose/nvim-colorizer.lua" },
})

require("colorizer").setup({
	filetypes = {
		"html",
		"htmlangular",
		"css",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"vue",
		"svelte",
		"astro",
		"toml",

		-- Options spécifiques par filetype
		css = {
			rgb_fn = true,
			hsl_fn = true,
		},
	},

	options = {
		display = {
			mode = "background",
		},
	},
})
