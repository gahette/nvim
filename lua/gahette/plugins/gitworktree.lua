-- =========================================================
-- GIT WORKTREE
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/ThePrimeagen/git-worktree.nvim" },
})

-- Activer les dépendances
vim.cmd.packadd("plenary.nvim")
vim.cmd.packadd("telescope.nvim")

-- Activer Git Worktree
vim.cmd.packadd("git-worktree.nvim")

local gitworktree = require("git-worktree")

gitworktree.setup()

-- Extension Telescope
require("telescope").load_extension("git_worktree")

-- =========================================================
-- KEYMAPS
-- =========================================================

-- Liste des worktrees
vim.keymap.set("n", "<leader>wl", function()
	require("telescope").extensions.git_worktree.git_worktrees()
end, {
	desc = "List Git Worktrees",
})

-- Création d'un worktree
vim.keymap.set("n", "<leader>wc", function()
	require("telescope").extensions.git_worktree.create_git_worktree()
end, {
	desc = "Create Git Worktree Branch",
})
