vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/windwp/nvim-ts-autotag" },
})

vim.cmd.packadd("nvim-treesitter")
vim.cmd.packadd("nvim-ts-autotag")

-- =========================================================
-- NVIM-TREESITTER
-- =========================================================

local treesitter = require("nvim-treesitter")

-- Installation des parsers
-- `norg` n'est plus distribué par nvim-treesitter (grammaire maintenue par
-- Neorg). Le parser utilisé par Snacks.image est compilé manuellement dans
-- `~/.local/share/nvim/site/parser/norg.so`.
treesitter.install({
	"json",
	"javascript",
	"typescript",
	"tsx",
	"go",
	"yaml",
	"html",
	"css",
	"python",
	"http",
	"prisma",
	"markdown",
	"markdown_inline",
	"latex",
	"scss",
	"typst",
	"vue",
	"svelte",
	"graphql",
	"bash",
	"lua",
	"vim",
	"dockerfile",
	"gitignore",
	"query",
	"regex",
	"vimdoc",
	"c",
	"java",
	"rust",
	"ron",
})

-- Configuration Treesitter
treesitter.setup()

-- Activation du highlighting pour tous les filetypes.
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		pcall(vim.treesitter.start)

		-- Indentation Treesitter (fonction expérimentale)
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})

-- =========================================================
-- NVIM-TS-AUTOTAG
-- =========================================================

require("nvim-ts-autotag").setup({
	opts = {
		enable_close = true,
		enable_rename = true,
		enable_close_on_slash = false,
	},

	per_filetype = {
		html = {
			enable_close = true,
		},

		typescriptreact = {
			enable_close = true,
		},
	},
})
