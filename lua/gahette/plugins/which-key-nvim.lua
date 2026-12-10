vim.pack.add({
	{ src = "https://github.com/folke/which-key.nvim" },
})

-- Le plugin which-key s'auto-initialise via son fichier plugin/,
-- mais on force le setup pour être explicite.
require("which-key").setup()

vim.keymap.set("n", "<leader>?", function()
  require("which-key").show({ global = true })
end, { desc = "Buffer Local Keymaps (which-key)" })
