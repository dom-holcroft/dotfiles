local M = {}

M.setup = function()
  require("mason-lspconfig").setup({
    ensure_installed = { "lua_ls", "tsserver", "ruff", "stylua", "haskell-language-server",  },  -- Specify the LSPs to install
  })

  require("mason-lspconfig").setup_handlers({
    -- Default handler (setup with default options for all servers)
    function(server_name)
      require("lspconfig")[server_name].setup({})
    end,

    ["lua_ls"] = function()
        require("lspconfig").lua_ls.setup {
        on_attach = M.on_attach,
        capabilities = M.capabilities,
        on_init = M.on_init,

        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
            workspace = {
              library = {
                vim.fn.expand "$VIMRUNTIME/lua",
                vim.fn.expand "$VIMRUNTIME/lua/vim/lsp",
                vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
                "${3rd}/luv/library",
              },
              maxPreload = 100000,
              preloadFileSize = 10000,
            },
          },
        },
      }
    end
    })
end

return M
