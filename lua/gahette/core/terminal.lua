-- =========================================================
-- TERMINAL FLOTTANT
-- Inspiré du travail de TJ DeVries
-- =========================================================

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", {
	desc = "Terminal: Exit terminal mode",
})

local state = {
	floating = {
		buf = nil,
		win = nil,
	},
}

local function create_floating_window(opts)
	opts = opts or {}

	local width = opts.width or math.floor(vim.o.columns * 0.8)
	local height = opts.height or math.floor(vim.o.lines * 0.8)

	local col = math.floor((vim.o.columns - width) / 2)
	local row = math.floor((vim.o.lines - height) / 2)

	local buf = opts.buf
	if not (buf and vim.api.nvim_buf_is_valid(buf)) then
		buf = vim.api.nvim_create_buf(false, true)
	end

	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		border = "rounded",
		style = "minimal",
		width = width,
		height = height,
		col = col,
		row = row,
	})

	return { buf = buf, win = win }
end

local function pop_terminal()
	-- Fermer le terminal s'il est déjà ouvert
	if state.floating.win and vim.api.nvim_win_is_valid(state.floating.win) then
		vim.api.nvim_win_hide(state.floating.win)
		return
	end

	-- Réutiliser le buffer du terminal précédent si possible
	local buf = state.floating.buf
	if not (buf and vim.api.nvim_buf_is_valid(buf)) then
		buf = nil
	end

	state.floating = create_floating_window({ buf = buf })

	local win_buf = vim.api.nvim_win_get_buf(state.floating.win)

	-- `:terminal` crée un nouveau buffer : on doit mémoriser celui de la fenêtre.
	if vim.bo[win_buf].buftype ~= "terminal" then
		vim.cmd.terminal()
		win_buf = vim.api.nvim_win_get_buf(state.floating.win)
	end

	state.floating.buf = win_buf
	vim.cmd.startinsert()
end

vim.api.nvim_create_user_command("TerminalPop", pop_terminal, {
	desc = "Toggle floating terminal",
})

vim.keymap.set({ "n", "t" }, "<leader>c/", pop_terminal, {
	desc = "Toggle floating terminal",
})
