return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local config = require("nvim-treesitter.configs")
      config.setup({
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        ensure_installed = {
          "c_sharp",
          "javascript",
          "typescript",
          "lua",
          "python",
          "json",
          "html",
          "css",
        }
      })
    end
  }
}
