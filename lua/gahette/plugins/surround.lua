-- nvim-surround désactivé pour le moment.
-- Utilisation de mini.surround à la place.

if false then
	vim.pack.add({
		{
			src = "https://github.com/kylechui/nvim-surround",
		},
	})

	vim.cmd.packadd("nvim-surround")

	require("nvim-surround").setup({})
end

-- Aide : :help nvim-surround.usage
