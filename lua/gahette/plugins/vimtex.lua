vim.pack.add({
	{
		src = "https://github.com/lervag/vimtex",
		version = "v2.17",
	},
})

vim.cmd.packadd("vimtex")

-- Configuration VimTeX
vim.g.tex_flavor = "latex"

vim.g.vimtex_compiler_method = "latexmk"

-- Ouverture des PDF avec l'application macOS par défaut.
vim.g.vimtex_view_method = "general"
vim.g.vimtex_view_general_viewer = "open"
vim.g.vimtex_view_general_options = "@pdf"
