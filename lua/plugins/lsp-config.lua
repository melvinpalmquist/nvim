return {
  -- Mason for installing other tools
  {
    "williamboman/mason.nvim",
    lazy = true,
    config = function()
      require('mason').setup({
        registries = {
          'github:Crashdummyy/mason-registry',
          'github:mason-org/mason-registry',
        },
      })
    end
  },

  -- Install the Python language server and formatter automatically.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = { "pyright", "ruff" },
    },
  },

  -- Mason LSP config for other servers (not angularls)
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    opts = {
      ensure_installed = {},            -- no angularls here
      automatic_installation = true,    -- auto install other servers
      handlers = {
        ["angularls"] = function() end, -- skip angularls entirely
      },
    },
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)
    end,
  },

  -- Roslyn for C#
  {
    "seblyng/roslyn.nvim",
    ft = "cs",
    opts = {
      filewatching = "roslyn"
    }
  },

  -- nvim-lspconfig for LSP servers
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      local lspconfig = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Lua LSP example
      lspconfig.lua_ls.setup({
        capabilities = capabilities,
      })

      -- Python language server
      lspconfig.pyright.setup({
        capabilities = capabilities,
      })

      lspconfig.angularls.setup({
        cmd = {
          "npx",
          "--no-install",
          "@angular/language-server",
          "--stdio",
          "--tsProbeLocations", vim.fn.expand("~/Kul_kod/DocumentHandler/document-handler-frontend/node_modules"),
          "--ngProbeLocations", vim.fn.expand("~/Kul_kod/DocumentHandler/document-handler-frontend/node_modules"),
          "--angularCoreVersion", "19.2.0",
        },
        root_dir = lspconfig.util.root_pattern("angular.json", "nx.json"),
        filetypes = { "typescript", "html" },
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Global keymaps for other LSPs
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
