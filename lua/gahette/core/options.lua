-- =========================================================
-- COMPATIBILITÉ
-- =========================================================

-- Plusieurs plugins (nvim-dap, lualine, nvim-autopairs…) appellent encore
-- `vim.tbl_flatten`, déprécié depuis Neovim 0.12. On fournit l'implémentation
-- équivalente pour éviter le warning de dépréciation sans modifier les plugins.
local function tbl_flatten(t)
	local result = {}
	local function flatten(value)
		local n = #value
		for i = 1, n do
			local v = value[i]
			if type(v) == "table" then
				flatten(v)
			elseif v then
				result[#result + 1] = v
			end
		end
	end
	flatten(t)
	return result
end

vim.tbl_flatten = tbl_flatten

-- LuaSnip 2.5.0 utilise encore `vim.F.if_nil`, déprécié depuis Neovim 0.13.
-- On pointe vers son remplaçant officiel pour éviter le warning sans modifier
-- le plugin. `vim.nonnil` n'existe pas encore sur Neovim 0.12.
if vim.nonnil then
	vim.F.if_nil = vim.nonnil
end

-- =========================================================
-- NETRW (désactivé, remplacé par Oil.nvim)
-- =========================================================

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- =========================================================
-- GENERAL
-- =========================================================

vim.opt.termguicolors = true
vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus")

-- =========================================================
-- LINE NUMBERS
-- =========================================================

vim.opt.number = true
vim.opt.relativenumber = true

-- =========================================================
-- INDENTATION
-- =========================================================

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false

-- =========================================================
-- TEXT WIDTH
-- =========================================================

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTextWidth", {
		clear = true,
	}),
	pattern = { "markdown", "text", "gitcommit", "rst" },
	callback = function()
		vim.opt_local.textwidth = 80
		vim.opt_local.formatoptions:append("t")
		vim.opt_local.smartindent = false
	end,
})

-- =========================================================
-- BACKUP / UNDO
-- =========================================================

vim.opt.swapfile = false
vim.opt.backup = false

vim.opt.undodir = vim.fn.expand("~/.vim/undodir")
vim.opt.undofile = true

-- Create undo directory if it does not exist
vim.fn.mkdir(vim.fn.expand("~/.vim/undodir"), "p")

-- =========================================================
-- SEARCH
-- =========================================================

vim.opt.inccommand = "split"

-- =========================================================
-- UI
-- =========================================================

vim.opt.background = "dark"
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "80"

-- =========================================================
-- FOLDING (nvim-ufo)
-- =========================================================

vim.opt.foldenable = true
vim.opt.foldmethod = "manual"
vim.opt.foldlevel = 99
vim.opt.foldcolumn = "0"

-- =========================================================
-- WINDOW SPLITS
-- =========================================================

vim.opt.splitright = true
vim.opt.splitbelow = true

-- =========================================================
-- CURSOR
-- =========================================================

vim.opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25"

-- =========================================================
-- MISC
-- =========================================================

vim.opt.isfname:append("@-@")
vim.opt.updatetime = 50

-- =========================================================
-- ANGULAR HTML TEMPLATES
-- =========================================================

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	group = vim.api.nvim_create_augroup("AngularTemplates", {
		clear = true,
	}),
	pattern = "*.component.html",
	callback = function()
		vim.bo.filetype = "htmlangular"
	end,
})
