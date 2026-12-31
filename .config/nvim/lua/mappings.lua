local map = vim.keymap.set

-- General
map("v", "<leader>y", '"+y', { desc = "Copy to clipboard" })
map("n", "<leader>y", '"+yy', { desc = "Copy line to clipboard" })
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "Clear search highlights" })

-- Mini.files
map("n", "<C-n>", function() require("mini.files").open() end, { desc = "Open mini.files" })

-- Telescope
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "Telescope live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Telescope find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Telescope help page" })
map("n", "<leader>ma", "<cmd>Telescope marks<CR>", { desc = "Telescope find marks" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "Telescope find oldfiles" })
map("n", "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "Telescope find in current buffer" })
map("n", "<leader>cm", "<cmd>Telescope git_commits<CR>", { desc = "Telescope git commits" })
map("n", "<leader>gt", "<cmd>Telescope git_status<CR>", { desc = "Telescope git status" })
map("n", "<leader>pt", "<cmd>Telescope terms<CR>", { desc = "Telescope pick hidden term" })
map("n", "<leader>th", "<cmd>Telescope themes<CR>", { desc = "Telescope nvchad themes" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Telescope find files" })
map("n", "<leader>fa", "<cmd>Telescope find_files follow=true no_ignore=true hidden=true<CR>", { desc = "Telescope find all files" })

-- Quarto
local runner = require("quarto.runner")
map("n", "<leader>r",  runner.run_cell,  { desc = "Run cell", silent = true })
map("n", "<leader>ru", runner.run_above, { desc = "Run cell and above", silent = true })
map("n", "<leader>ra", runner.run_all,   { desc = "Run all cells", silent = true })
map("n", "<leader>rl", runner.run_line,  { desc = "Run line", silent = true })
map("v", "<leader>r",  runner.run_range, { desc = "Run visual range", silent = true })
map("n", "<leader>RA", function() runner.run_all(true) end, { desc = "Run all cells of all languages", silent = true })

-- Formatting & Utilities
map('n', '<leader>f', vim.lsp.buf.format, { desc = "Format current buffer", silent = true })
map("n", "<leader>h", "<cmd>!xdg-open %<CR>", { desc = "Open current file in web browser", silent = true })

-- Diagnostics (Errors/Warnings)
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Go to previous error" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Go to next error" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show line error messages" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })

-- LSP Attach Autocommand & Mappings
vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    -- We create a local map function specifically for this buffer
    local bufmap = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
    end

    bufmap('n', 'K', vim.lsp.buf.hover, "Hover Documentation")
    bufmap('n', 'gd', vim.lsp.buf.definition, "Go to Definition")
    bufmap('n', 'gD', vim.lsp.buf.declaration, "Go to Declaration")
    bufmap('n', 'gi', vim.lsp.buf.implementation, "Go to Implementation")
    bufmap('n', '<leader>rn', vim.lsp.buf.rename, "Rename Symbol")
    bufmap('n', '<leader>ca', vim.lsp.buf.code_action, "Code Action")

    -- Enable Inlay Hints if supported
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
      vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
    end
  end,
})

-- C++ Specific
map("n", "<leader>gh", "<cmd>ClangdSwitchSourceHeader<cr>", { desc = "Switch Source/Header" })
