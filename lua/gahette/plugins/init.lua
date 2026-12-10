-- =========================================================
-- CORE PLUGINS
-- =========================================================

vim.pack.add({
	-- Lua functions used by many plugins
	{ src = "https://github.com/nvim-lua/plenary.nvim" },

	-- Icons used by lualine, telescope, incline, oil, trouble...
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },

	-- Tmux and Neovim split navigation
	{ src = "https://github.com/christoomey/vim-tmux-navigator" },

	-- Lua development support
	{ src = "https://github.com/folke/lazydev.nvim" },
})

vim.cmd.packadd("plenary.nvim")
vim.cmd.packadd("nvim-web-devicons")
vim.cmd.packadd("vim-tmux-navigator")

-- =========================================================
-- LAZYDEV
-- =========================================================

require("lazydev").setup({
	library = {
		{
			path = "${3rd}/plenary.nvim/lua",
			words = { "plenary" },
		},
	},
})

-- =========================================================
-- PLUGIN MODULES
-- =========================================================
-- Les modules sont chargés dans un ordre explicite : certains
-- packadd() des dépendances (telescope, cmp, treesitter, ...) et
-- doivent donc passer après elles.
--
-- Volontairement absents :
--   * auto-session  : plugin non installé, à activer explicitement
--   * harpoon       : fichier vide
--   * nvim-tree     : désactivé (remplacé par oil + mini.files)
--   * surround      : désactivé au profit de mini.surround

local modules = {
	"colorscheme",
	"comment",
	"treesitter",
	"nvim-cmp",
	"auto-pairs",
	"linting",
	"formatting",
	"lsp.mason",
	"lsp.lspconfig",
	"telescope",
	"gitworktree",
	"gitstuff",
	"debugging",
	"mini",
	"oil",
	"lualine",
	"incline",
	"noice",
	"tiny-inline-diagnostic",
	"todo-comments",
	"trouble",
	"render-markdown",
	"image-support",
	"colorizer",
	"fff",
	"snacks",
	"emmet",
	"tailwind-tools",
	"supermaven",
	"wilder",
	"which-key-nvim",
	"undotree",
	"vim-maximizer",
	"vimtex",
	"showkeys",
	"nvim-ufo",
	"nvim-tmux-navigator",
}

for _, module in ipairs(modules) do
	require("gahette.plugins." .. module)
end

-- =========================================================
-- LOAD PLUGIN FILES
-- =========================================================
-- `vim.pack.add()` exécuté pendant init.lua ne source pas les
-- fichiers `plugin/` (load = false). On les charge maintenant que
-- toute la configuration est en place.

for _, plugin in ipairs(vim.pack.get()) do
	if plugin.active then
		pcall(vim.cmd.packadd, plugin.spec.name)
	end
end
