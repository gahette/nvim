-- =========================================================
-- GIT PLUGINS
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/tpope/vim-fugitive" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
})

-- =========================================================
-- VIM-FUGITIVE
-- =========================================================

vim.keymap.set("n", "<leader>gg", "<cmd>tabnew | Git | only<cr>", { desc = "Fugitive fullscreen tab" })

local myFugitive = vim.api.nvim_create_augroup("myFugitive", {})

vim.api.nvim_create_autocmd("BufWinEnter", {
	group = myFugitive,
	pattern = "*",
	callback = function()
		if vim.bo.ft ~= "fugitive" then
			return
		end

		local bufnr = vim.api.nvim_get_current_buf()
		local opts = {
			buffer = bufnr,
			remap = false,
		}

		-- Push
		vim.keymap.set("n", "<leader>P", function()
			vim.cmd.Git("push")
		end, opts)

		-- Pull avec rebase
		vim.keymap.set("n", "<leader>p", function()
			vim.cmd.Git({ "pull", "--rebase" })
		end, opts)

		-- Configuration du upstream de la branche
		vim.keymap.set("n", "<leader>tu", ":Git push -u origin ", opts)
	end,
})

-- =========================================================
-- GITSIGNS
-- =========================================================

require("gitsigns").setup({
	on_attach = function(bufnr)
		local gs = package.loaded.gitsigns

		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, {
				buffer = bufnr,
				desc = desc,
			})
		end

		-- Navigation
		map("n", "]h", gs.next_hunk, "Next Hunk")
		map("n", "[h", gs.prev_hunk, "Prev Hunk")

		-- Actions
		map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
		map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")

		map("v", "<leader>gs", function()
			gs.stage_hunk({
				vim.fn.line("."),
				vim.fn.line("v"),
			})
		end, "Stage hunk")

		map("v", "<leader>gr", function()
			gs.reset_hunk({
				vim.fn.line("."),
				vim.fn.line("v"),
			})
		end, "Reset hunk")

		map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
		map("n", "<leader>gR", gs.reset_buffer, "Reset buffer")
		map("n", "<leader>gu", gs.undo_stage_hunk, "Undo stage hunk")
		map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")

		map("n", "<leader>gbl", function()
			gs.blame_line({ full = true })
		end, "Blame line")

		map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle line blame")
		map("n", "<leader>gd", gs.diffthis, "Diff this")

		map("n", "<leader>gD", function()
			gs.diffthis("~")
		end, "Diff this ~")

		-- Text object
		map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Gitsigns select hunk")
	end,
})
