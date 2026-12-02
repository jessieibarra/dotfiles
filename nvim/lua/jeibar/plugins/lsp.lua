return {
 -- Mason: install tooling, keep it eager (don’t defer setup)
  {
    "mason-org/mason.nvim",
    build = ":MasonUpdate",
    opts = {}, -- lazy.nvim will call require("mason").setup(opts)
  },

  -- LSP configs provider (server definitions)
  {
    "neovim/nvim-lspconfig",
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      -- Enable the servers you want (these names come from lspconfig configs)
      -- Run :help lspconfig-all for full list
      vim.lsp.enable({
        "lua_ls",
        "pyright",
        "gopls",
        "rust_analyzer",
        "ts_ls",
      })

      -- Nice-to-have keymaps
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "<leader>f", function()
            vim.lsp.buf.format({ async = true })
          end, opts)
        end,
      })
    end,
  },
}

