-- =========================================================
-- LEADER KEYS
-- =========================================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- =========================================================
-- KEYMAP OPTIONS
-- =========================================================

local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

-- =========================================================
-- GENERAL
-- =========================================================

-- Source current file
keymap("n", "<leader><leader>", "<cmd>source %<CR>", {
	desc = "Source current file",
})

-- Move selected lines
keymap("v", "J", ":m '>+1<CR>gv=gv", {
	desc = "Move selection down",
})

keymap("v", "K", ":m '<-2<CR>gv=gv", {
	desc = "Move selection up",
})

-- Join lines without moving cursor
keymap("n", "J", "mzJ`z")

-- Keep cursor centered when scrolling
keymap("n", "<C-d>", "<C-d>zz", {
	desc = "Scroll down and center",
})

keymap("n", "<C-u>", "<C-u>zz", {
	desc = "Scroll up and center",
})

-- Keep search results centered
keymap("n", "n", "nzzzv")
keymap("n", "N", "Nzzzv")

-- Keep visual selection when indenting
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- =========================================================
-- CLIPBOARD / PASTE
-- =========================================================

-- Paste without replacing register
keymap("x", "<leader>P", [["_dP]], {
	desc = "Paste without overwriting register",
})

-- Paste without overwriting register
keymap("v", "p", '"_dp', opts)

-- Copy line to system clipboard
keymap("n", "<leader>Y", [["+Y]], {
	desc = "Copy line to system clipboard",
})

-- Delete without overwriting register
keymap({ "n", "v" }, "<leader>dd", [["_d]], {
	desc = "Delete without yanking",
})

-- Prevent x from overwriting register
keymap("n", "x", '"_x', opts)

-- =========================================================
-- INSERT / NORMAL MODE
-- =========================================================

-- Escape insert mode
keymap("i", "<C-c>", "<Esc>", {
	desc = "Escape insert mode",
})

-- Clear search highlighting
keymap("n", "<C-c>", "<cmd>nohlsearch<CR>", {
	desc = "Clear search highlighting",
})

-- Disable Q
keymap("n", "Q", "<nop>")

-- =========================================================
-- LSP / FORMATTING
-- =========================================================

-- Format current buffer (conform.nvim, repli sur le LSP)
keymap("n", "<leader>f", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, {
	desc = "Format buffer",
})

-- =========================================================
-- SEARCH / REPLACE
-- =========================================================

-- Replace word under cursor globally
keymap("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], {
	desc = "Replace word under cursor globally",
})

-- =========================================================
-- TERMINAL / TMUX
-- =========================================================

-- Start new tmux session using tmux-sessionizer
keymap("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>", {
	desc = "Open tmux sessionizer",
})

-- =========================================================
-- FILE OPERATIONS
-- =========================================================

-- Make current file executable
keymap("n", "<leader>X", "<cmd>!chmod +x %<CR>", {
	silent = true,
	desc = "Make file executable",
})

-- Copy current file path to clipboard
keymap("n", "<leader>yp", function()
	local filePath = vim.fn.expand("%:~")
	vim.fn.setreg("+", filePath)
	print("File path copied to clipboard: " .. filePath)
end, {
	desc = "Copy file path to clipboard",
})

-- =========================================================
-- YANK HIGHLIGHT
-- =========================================================

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("UserHighlightYank", {
		clear = true,
	}),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- =========================================================
-- TAB MANAGEMENT
-- =========================================================

keymap("n", "<leader>to", "<cmd>tabnew<CR>", {
	desc = "Open new tab",
})

keymap("n", "<leader>tx", "<cmd>tabclose<CR>", {
	desc = "Close current tab",
})

keymap("n", "<leader>tn", "<cmd>tabnext<CR>", {
	desc = "Go to next tab",
})

keymap("n", "<leader>tp", "<cmd>tabprevious<CR>", {
	desc = "Go to previous tab",
})

keymap("n", "<leader>tf", "<cmd>tabnew %<CR>", {
	desc = "Open current file in new tab",
})

-- =========================================================
-- SPLIT MANAGEMENT
-- =========================================================

keymap("n", "<leader>sv", "<C-w>v", {
	desc = "Split window vertically",
})

keymap("n", "<leader>sh", "<C-w>s", {
	desc = "Split window horizontally",
})

keymap("n", "<leader>se", "<C-w>=", {
	desc = "Make splits equal size",
})

keymap("n", "<leader>sx", "<cmd>close<CR>", {
	desc = "Close current split",
})
