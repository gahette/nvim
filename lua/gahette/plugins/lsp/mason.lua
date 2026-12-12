-- =========================================================
-- MASON PLUGINS
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
})

-- =========================================================
-- IMPORTS
-- =========================================================

local mason = require("mason")
local mason_lspconfig = require("mason-lspconfig")
local mason_tool_installer = require("mason-tool-installer")

-- =========================================================
-- MASON SETUP
-- =========================================================

mason.setup({
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
})

-- =========================================================
-- MASON LSP CONFIG
-- =========================================================

mason_lspconfig.setup({
	automatic_enable = false,

	ensure_installed = {
		-- Lua
		"lua_ls",

		-- JavaScript / TypeScript
		"ts_ls",
		"angularls",
		"astro",

		-- HTML / CSS
		"html",
		"cssls",
		"tailwindcss",

		-- Go
		"gopls",

		-- C / C++
		"clangd",

		-- Emmet
		"emmet_language_server",

		-- Markdown
		"marksman",
	},
})

-- =========================================================
-- MASON TOOL INSTALLER
-- =========================================================

mason_tool_installer.setup({
	ensure_installed = {
		-- Formatters
		"prettier",
		"stylua",
		"isort",
		"shfmt",
		"mdformat",
		"markdown-toc",

		-- Linters
		"pylint",

		-- Language tools
		"denols",
	},

	auto_update = false,
	run_on_start = true,
	start_delay = 3000,
})
