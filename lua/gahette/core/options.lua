-- =========================================================
-- NETRW
-- =========================================================

vim.g.loaded_netrw = 0
vim.g.loaded_netrwPlugin = 0
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3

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
