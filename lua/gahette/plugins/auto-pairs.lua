-- =========================================================
-- PLUGINS
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/windwp/nvim-autopairs" },
})

-- Dépendance déjà déclarée dans nvim-cmp.lua
vim.cmd.packadd("nvim-cmp")

-- =========================================================
-- NVIM-AUTOPAIRS
-- =========================================================

local autopairs = require("nvim-autopairs")

autopairs.setup({
	check_ts = true,

	disable_filetype = {
		"TelescopePrompt",
	},

	ts_config = {
		lua = { "string" },
		-- javascript = { "template_string" },
		java = false,
	},
})

-- =========================================================
-- NVIM-CMP INTEGRATION
-- =========================================================

local cmp_autopairs = require("nvim-autopairs.completion.cmp")
local cmp = require("cmp")

cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
