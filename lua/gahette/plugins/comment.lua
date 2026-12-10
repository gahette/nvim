-- =========================================================
-- PLUGINS
-- =========================================================

vim.pack.add({
	{
		src = "https://github.com/numToStr/Comment.nvim",
		name = "comment.nvim",
	},
	{
		src = "https://github.com/JoosepAlviste/nvim-ts-context-commentstring",
	},
}, {
	confirm = false,
})

-- =========================================================
-- TREESITTER CONTEXT COMMENTSTRING
-- =========================================================

require("ts_context_commentstring").setup({
	enable_autocmd = false,
})

-- =========================================================
-- COMMENT.NVIM
-- =========================================================

local comment = require("Comment")

local ts_context_commentstring = require("ts_context_commentstring.integrations.comment_nvim")

comment.setup({
	padding = true,
	sticky = true,
	ignore = "^$",

	pre_hook = ts_context_commentstring.create_pre_hook(),

	-- Raccourcis d'origine
	toggler = {
		line = "gcc",
		block = "gbc",
	},

	opleader = {
		line = "gc",
		block = "gb",
	},

	mappings = {
		basic = true,
		extra = false,
	},
})
