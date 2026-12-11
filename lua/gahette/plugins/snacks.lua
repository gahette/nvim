-- =========================================================
-- SNACKS.NVIM
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/folke/snacks.nvim" },
})

vim.cmd.packadd("snacks.nvim")

-- Ghostty implémente le protocole Kitty Graphics. Snacks le détecte via une
-- requête XTVERSION qui peut échouer en headless, dans tmux ou selon la
-- configuration du terminal. On force la détection quand on est bien dans
-- Ghostty pour éviter les faux négatifs de `:checkhealth snacks`.
if vim.env.TERM_PROGRAM == "ghostty" then
	vim.env.SNACKS_GHOSTTY = "1"
end

require("snacks").setup({

	-- =====================================================
	-- STYLES
	-- =====================================================

	styles = {
		input = {
			keys = {
				n_esc = {
					"<C-c>",
					{ "cmp_close", "cancel" },
					mode = "n",
					expr = true,
				},
				i_esc = {
					"<C-c>",
					{ "cmp_close", "stopinsert" },
					mode = "i",
					expr = true,
				},
			},
		},
	},

	-- =====================================================
	-- MODULES
	-- =====================================================

	bigfile = {
		enabled = true,
	},

	input = {
		enabled = true,
	},

	quickfile = {
		enabled = true,
		exclude = { "latex" },
	},

	-- =====================================================
	-- PICKER
	-- =====================================================

	picker = {
		enabled = true,

		matchers = {
			frecency = true,
			cwd_bonus = false,
		},

		exclude = {
			".git",
			"node_modules",
			"dist",
			"build",
		},

		formatters = {
			file = {
				filename_first = true,
				filename_only = false,
				icon_width = 2,
			},
		},

		layout = {
			-- default, ivy, ivy-split, telescope, vscode,
			-- select, sidebar
			preset = "telescope",
			cycle = false,
		},

		layouts = {
			select = {
				preview = false,
				layout = {
					backdrop = false,
					width = 0.6,
					min_width = 80,
					height = 0.4,
					min_height = 10,
					box = "vertical",
					border = "rounded",
					title = "{title}",
					title_pos = "center",
					{ win = "input", height = 1, border = "bottom" },
					{ win = "list", border = "none" },
					{
						win = "preview",
						title = "{preview}",
						width = 0.6,
						height = 0.4,
						border = "top",
					},
				},
			},

			telescope = {
				reverse = true,
				layout = {
					box = "horizontal",
					backdrop = false,
					width = 0.8,
					height = 0.9,
					border = "none",
					{
						box = "vertical",
						{
							win = "list",
							title = " Results ",
							title_pos = "center",
							border = "rounded",
						},
						{
							win = "input",
							height = 1,
							border = "rounded",
							title = "{title} {live} {flags}",
							title_pos = "center",
						},
					},
					{
						win = "preview",
						title = "{preview:Preview}",
						width = 0.50,
						border = "rounded",
						title_pos = "center",
					},
				},
			},

			ivy = {
				layout = {
					box = "vertical",
					backdrop = false,
					width = 0,
					height = 0.4,
					position = "bottom",
					border = "top",
					title = " {title} {live} {flags}",
					title_pos = "left",
					{ win = "input", height = 1, border = "bottom" },
					{
						box = "horizontal",
						{ win = "list", border = "none" },
						{
							win = "preview",
							title = "{preview}",
							width = 0.5,
							border = "left",
						},
					},
				},
			},
		},
	},

	-- =====================================================
	-- IMAGE
	-- =====================================================

	image = {
		enabled = function()
			return vim.bo.filetype == "markdown"
		end,

		-- Le rendu mathématique des fichiers Markdown est assuré par
		-- render-markdown.nvim (utftex / latex2text). On le désactive ici
		-- pour éviter un double rendu et le conflit signalé par
		-- `:checkhealth render-markdown`.
		math = {
			enabled = false,
		},

		doc = {
			float = false,
			inline = false,
			max_width = 50,
			max_height = 30,
			wo = {
				wrap = false,
			},
		},

		convert = {
			notify = true,
			command = "magick",
		},

		img_dirs = {
			"img",
			"images",
			"assets",
			"static",
			"public",
			"media",
			"attachments",
			"Archives/All-Vault-Images/",
			"~/Library",
			"~/Downloads",
		},
	},

	-- =====================================================
	-- DASHBOARD
	-- =====================================================

	dashboard = {
		enabled = true,

		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
			{
				section = "terminal",
				cmd = "ascii-image-converter ~/Pictures/sangoku.jpg -C -c",
				random = 15,
				pane = 2,
				indent = 15,
				height = 50,
			},
		},
	},
})

-- =========================================================
-- HEALTH
-- =========================================================
-- Les notifications passent par nvim-notify (voir noice.lua) : le module
-- `Snacks.notifier` est donc volontairement désactivé. Son healthcheck est
-- prévu pour vérifier qu'il remplace `vim.notify` et signale dans ce cas une
-- erreur trompeuse (`is not ready`). On retire uniquement ce contrôle.
require("snacks.notifier").meta.health = false

-- Modules volontairement laissés désactivés (ils apparaissent en `setup
-- {disabled}` dans `:checkhealth snacks`) :
-- - `explorer` : remplacé par Oil.nvim
-- - `scope`, `scroll`, `statuscolumn`, `words` : non utilisés

-- =========================================================
-- HEADLESS
-- =========================================================
-- Snacks initialise ses modules UI (dashboard, input, picker) sur
-- `UIEnter`. En headless cet événement n'est jamais émis, ce qui fait
-- apparaître de faux négatifs dans `:checkhealth snacks` (notamment
-- `vim.ui.input` / `vim.ui.select` non remplacés). On déclenche donc
-- uniquement le groupe d'autocmds de Snacks.
if #vim.api.nvim_list_uis() == 0 then
	vim.api.nvim_exec_autocmds("UIEnter", { group = "snacks" })
end

-- =========================================================
-- KEYMAPS
-- =========================================================

-- LazyGit
vim.keymap.set("n", "<leader>lg", function()
	require("snacks").lazygit()
end, {
	desc = "Lazygit",
})

vim.keymap.set("n", "<leader>gl", function()
	require("snacks").lazygit.log()
end, {
	desc = "Lazygit Logs",
})

-- Other utilities
vim.keymap.set("n", "<leader>rN", function()
	require("snacks").rename.rename_file()
end, {
	desc = "Fast Rename Current File",
})

vim.keymap.set("n", "<leader>dB", function()
	require("snacks").bufdelete()
end, {
	desc = "Delete or Close Buffer (Confirm)",
})

-- =====================================================
-- SNACKS PICKER
-- =====================================================

vim.keymap.set("n", "<leader>pc", function()
	require("snacks").picker.files({
		cwd = vim.fn.stdpath("config") .. "/lua",
	})
end, {
	desc = "Find Config File",
})

vim.keymap.set("n", "<leader>ps", function()
	require("snacks").picker.grep()
end, {
	desc = "Grep word",
})

vim.keymap.set({ "n", "x" }, "<leader>pws", function()
	require("snacks").picker.grep_word()
end, {
	desc = "Search Visual selection or Word",
})

vim.keymap.set("n", "<leader>pk", function()
	require("snacks").picker.keymaps({
		layout = "ivy",
	})
end, {
	desc = "Search Keymaps (Snacks Picker)",
})

-- =====================================================
-- GIT
-- =====================================================

vim.keymap.set("n", "<leader>gbr", function()
	require("snacks").picker.git_branches({
		layout = "select",
	})
end, {
	desc = "Pick and Switch Git Branches",
})

-- =====================================================
-- OTHER UTILITIES
-- =====================================================

vim.keymap.set("n", "<leader>th", function()
	require("snacks").picker.colorschemes({
		layout = "ivy",
	})
end, {
	desc = "Pick Color Schemes",
})

vim.keymap.set("n", "<leader>vh", function()
	require("snacks").picker.help()
end, {
	desc = "Help Pages",
})

-- =====================================================
-- TODO COMMENTS
-- =====================================================

-- todo-comments.nvim doit être installé séparément.
-- Cette configuration ne le déclare pas une deuxième fois.

vim.keymap.set("n", "<leader>pt", function()
	require("snacks").picker.todo_comments()
end, {
	desc = "All TODO comments",
})

vim.keymap.set("n", "<leader>pT", function()
	require("snacks").picker.todo_comments({
		keywords = { "TODO", "FORGETNOT", "FIXME" },
	})
end, {
	desc = "Main TODO comments",
})
