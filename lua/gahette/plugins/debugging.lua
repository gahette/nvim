-- =========================================================
-- DEBUGGER PLUGINS
-- =========================================================

vim.pack.add({
	{ src = "https://github.com/mfussenegger/nvim-dap" },
	{ src = "https://github.com/nvim-neotest/nvim-nio" },
	{ src = "https://github.com/rcarriga/nvim-dap-ui" },
	{ src = "https://github.com/leoluz/nvim-dap-go" },
})

-- =========================================================
-- IMPORTS
-- =========================================================

local dap = require("dap")
local dapui = require("dapui")

-- =========================================================
-- DAP-GO
-- =========================================================

require("dap-go").setup()

-- =========================================================
-- DAP-UI
-- =========================================================

dapui.setup()

-- =========================================================
-- DAP LISTENERS
-- =========================================================

dap.listeners.before.attach.dapui_config = function()
	dapui.open()
end

dap.listeners.before.launch.dapui_config = function()
	dapui.open()
end

dap.listeners.before.event_terminated.dapui_config = function()
	dapui.close()
end

dap.listeners.before.event_exited.dapui_config = function()
	dapui.close()
end

-- =========================================================
-- KEYMAPS
-- =========================================================

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, {
	desc = "Debug: Toggle breakpoint",
})

vim.keymap.set("n", "<leader>dc", dap.continue, {
	desc = "Debug: Continue",
})
