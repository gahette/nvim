-- =========================================================
-- PLUGINS
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
	{ src = "https://github.com/antosha417/nvim-lsp-file-operations" },
})

-- File operations
require("lsp-file-operations").setup()

-- =========================================================
-- LSP KEYMAPS
-- =========================================================

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(ev)
		local opts = { buffer = ev.buf, silent = true }

		local keymap = vim.keymap.set

		keymap(
			"n",
			"gR",
			"<cmd>Telescope lsp_references<CR>",
			vim.tbl_extend("force", opts, { desc = "Show LSP references" })
		)

		keymap("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to declaration" }))

		keymap(
			"n",
			"gd",
			"<cmd>Telescope lsp_definitions<CR>",
			vim.tbl_extend("force", opts, { desc = "Show LSP definitions" })
		)

		keymap(
			"n",
			"gi",
			"<cmd>Telescope lsp_implementations<CR>",
			vim.tbl_extend("force", opts, { desc = "Show LSP implementations" })
		)

		keymap(
			"n",
			"gt",
			"<cmd>Telescope lsp_type_definitions<CR>",
			vim.tbl_extend("force", opts, { desc = "Show LSP type definitions" })
		)

		keymap(
			{ "n", "v" },
			"<leader>vca",
			vim.lsp.buf.code_action,
			vim.tbl_extend("force", opts, { desc = "See available code actions" })
		)

		keymap("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Smart rename" }))

		keymap(
			"n",
			"<leader>lD",
			"<cmd>Telescope diagnostics bufnr=0<CR>",
			vim.tbl_extend("force", opts, { desc = "Show buffer diagnostics" })
		)

		keymap(
			"n",
			"<leader>ld",
			vim.diagnostic.open_float,
			vim.tbl_extend("force", opts, { desc = "Show line diagnostics" })
		)

		keymap("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Show documentation" }))

		keymap("n", "<leader>rs", "<cmd>lsp restart<CR>", vim.tbl_extend("force", opts, { desc = "Restart LSP" }))

		keymap("i", "<C-h>", vim.lsp.buf.signature_help, vim.tbl_extend("force", opts, { desc = "Signature help" }))
	end,
})

-- =========================================================
-- DIAGNOSTICS
-- =========================================================

local signs = {
	[vim.diagnostic.severity.ERROR] = " ",
	[vim.diagnostic.severity.WARN] = " ",
	[vim.diagnostic.severity.HINT] = "󰠠 ",
	[vim.diagnostic.severity.INFO] = " ",
}

local augroup = vim.api.nvim_create_augroup("LspDiagnosticsHold", {
	clear = true,
})

-- tiny-inline-diagnostic affiche les diagnostics en mode virtuel :
-- le virtual_text natif est donc désactivé par défaut.
local virtual_text_enabled = false

-- Check if cursor is over a diagnostic
local function cursor_over_diagnostic()
	local bufnr = vim.api.nvim_get_current_buf()
	local cursor_pos = vim.api.nvim_win_get_cursor(0)

	local lnum = cursor_pos[1] - 1
	local col = cursor_pos[2]

	local diags = vim.diagnostic.get(bufnr, { lnum = lnum })

	for _, diag in ipairs(diags) do
		if diag.end_lnum == lnum and col >= diag.col and col < diag.end_col then
			return true
		end
	end

	return false
end

-- Check if a floating window is already open
local function has_floating_win()
	for _, winid in ipairs(vim.api.nvim_list_wins()) do
		local cfg = vim.api.nvim_win_get_config(winid)

		if cfg.relative ~= "" then
			return true
		end
	end

	return false
end

-- Évite d'afficher deux fois les diagnostics (tiny-inline + virtual_text)
local function sync_tiny_inline()
	if not package.loaded["tiny-inline-diagnostic"] then
		return
	end

	local tiny = require("tiny-inline-diagnostic")

	if virtual_text_enabled then
		tiny.disable()
	else
		tiny.enable()
	end
end

-- Update diagnostic configuration
local function update_diagnostic_config()
	vim.diagnostic.config({
		signs = { text = signs },
		virtual_text = virtual_text_enabled,
		underline = true,
		update_in_insert = false,
		float = {
			focusable = false,
			style = "minimal",
			border = "rounded",
			source = true,
		},
	})

	sync_tiny_inline()
end

-- Initial configuration
update_diagnostic_config()

-- Toggle virtual text
vim.keymap.set("n", "<leader>lx", function()
	virtual_text_enabled = not virtual_text_enabled
	update_diagnostic_config()
end, { desc = "Toggle LSP virtual text" })

-- Toggle virtual text / precise diagnostic hover
vim.keymap.set("n", "<leader>ll", function()
	virtual_text_enabled = not virtual_text_enabled
	update_diagnostic_config()

	vim.api.nvim_clear_autocmds({ group = augroup })

	if not virtual_text_enabled then
		vim.api.nvim_create_autocmd("CursorHold", {
			group = augroup,
			callback = function()
				if cursor_over_diagnostic() and not has_floating_win() then
					vim.diagnostic.open_float(nil, {
						focusable = false,
						close_events = {
							"CursorMoved",
							"CursorMovedI",
							"BufHidden",
							"InsertCharPre",
							"WinLeave",
						},
					})
				end
			end,
		})
	end
end, { desc = "Toggle LSP diagnostic display mode" })

-- =========================================================
-- LSP CAPABILITIES
-- =========================================================

local cmp_nvim_lsp = require("cmp_nvim_lsp")
local file_operations = require("lsp-file-operations")

local capabilities = vim.tbl_deep_extend(
	"force",
	vim.lsp.protocol.make_client_capabilities(),
	cmp_nvim_lsp.default_capabilities(),
	file_operations.default_capabilities()
)

-- Global LSP settings
vim.lsp.config("*", {
	capabilities = capabilities,
})

-- =========================================================
-- LUA LANGUAGE SERVER
-- =========================================================

local lua_library = vim.api.nvim_get_runtime_file("", true)

vim.list_extend(lua_library, {
	vim.fn.stdpath("config") .. "/lua",
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = { "vim" },
			},
			completion = {
				callSnippet = "Replace",
			},
			workspace = {
				library = lua_library,
				checkThirdParty = false,
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

-- =========================================================
-- EMMET
-- =========================================================

vim.lsp.config("emmet_language_server", {
	filetypes = {
		"css",
		"html",
		"htmlangular",
		"javascript",
		"javascriptreact",
		"less",
		"typescriptreact",
	},
	init_options = {
		includeLanguages = {},
		excludeLanguages = {},
		extensionsPath = {},
		preferences = {},
		showAbbreviationSuggestions = true,
		showExpandedAbbreviation = "always",
		showSuggestionsAsSnippets = false,
		syntaxProfiles = {},
		variables = {},
	},
})

-- =========================================================
-- TYPESCRIPT / JAVASCRIPT
-- =========================================================

vim.lsp.config("ts_ls", {
	filetypes = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
	single_file_support = true,
	init_options = {
		preferences = {
			includeCompletionsForModuleExports = true,
			includeCompletionsForImportStatements = true,
		},
	},
	settings = {
		javascript = {
			validate = {
				enable = false,
			},
		},
	},
})

-- =========================================================
-- GO
-- =========================================================

vim.lsp.config("gopls", {
	-- `gotmpl` est proposé par nvim-lspconfig mais reste un filetype inconnu
	-- de Neovim (aucune détection de fichier `.gotmpl`), d'où un warning dans
	-- `:checkhealth vim.lsp`.
	filetypes = {
		"go",
		"gomod",
		"gowork",
	},
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
			},
			staticcheck = true,
			gofumpt = true,
		},
	},
})

-- =========================================================
-- CSS / SCSS / LESS
-- =========================================================

vim.lsp.config("cssls", {
	filetypes = {
		"css",
		"scss",
		"less",
		"htmlangular",
	},
	init_options = {
		provideFormatter = true,
	},
	single_file_support = true,
	settings = {
		css = {
			lint = {
				unknownAtRules = "ignore",
			},
			validate = true,
		},
		scss = {
			lint = {
				unknownAtRules = "ignore",
			},
			validate = true,
		},
		less = {
			lint = {
				unknownAtRules = "ignore",
			},
			validate = true,
		},
	},
})

-- =========================================================
-- TAILWIND CSS
-- =========================================================

vim.lsp.config("tailwindcss", {
	filetypes = {
		"html",
		"htmlangular",
		"css",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"svelte",
		"vue",
		"astro",
	},
	-- `init_options.userLanguages` est déprécié par le serveur Tailwind.
	settings = {
		tailwindCSS = {
			includeLanguages = {
				astro = "html",
			},
		},
	},
})

-- =========================================================
-- MARKDOWN
-- =========================================================

vim.lsp.config("marksman", {
	-- `markdown.mdx` n'est pas un filetype connu de Neovim (voir gopls).
	filetypes = {
		"markdown",
	},
})

-- =========================================================
-- ANGULAR
-- =========================================================

vim.lsp.config("angularls", {
	-- Sans projet Angular, `ngserver` démarrait sur chaque fichier
	-- TypeScript/HTML avec un `root_dir` nil. On exige un vrai workspace.
	workspace_required = true,
})

-- =========================================================
-- ENABLE LSP SERVERS
-- =========================================================

vim.lsp.enable({
	"lua_ls",
	"html",
	"cssls",
	"emmet_language_server",
	"ts_ls",
	"gopls",
	"clangd",
	"astro",
	"angularls",
	"tailwindcss",
	"marksman",
})
