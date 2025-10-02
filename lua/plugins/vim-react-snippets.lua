return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "mlaursen/vim-react-snippets",
  },
  opts = function()
    -- Set up highlighting for ghost text
    vim.api.nvim_set_hl(0, "CmpGhostText", { link = "Comment", default = true })

    -- Lazy load vim-react-snippets
    require("vim-react-snippets").lazy_load()

    -- Get nvim-cmp instance
    local cmp = require("cmp")

    -- Get LuaSnip instance
    local luasnip = require("luasnip")

    -- Function to compare completion items
    local compare = cmp.config.compare

    -- Your other nvim-cmp configuration goes here
  end,
}
