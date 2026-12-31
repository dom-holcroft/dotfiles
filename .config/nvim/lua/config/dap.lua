local dap = require("dap")
local dapui = require("dapui")

-- 1. Setup Mason-DAP to auto-install the C++ debugger
require("mason-nvim-dap").setup({
    ensure_installed = { "codelldb" },
    automatic_installation = true,
})

-- 2. Setup the UI
dapui.setup()

-- Auto-open the UI when debugging starts, close when it ends
dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end

-- 3. Keymaps for debugging
local map = vim.keymap.set
map("n", "<F5>", dap.continue, { desc = "Debug: Start/Continue" })
map("n", "<F10>", dap.step_over, { desc = "Debug: Step Over" })
map("n", "<F11>", dap.step_into, { desc = "Debug: Step Into" })
map("n", "<F12>", dap.step_out, { desc = "Debug: Step Out" })
map("n", "<leader>b", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
map("n", "<leader>B", function()
    dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Debug: Set Conditional Breakpoint" })
