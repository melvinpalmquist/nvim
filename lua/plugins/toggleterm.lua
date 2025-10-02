return {
  {
    'akinsho/toggleterm.nvim',
    version = "*",
    config = function()
      require('toggleterm').setup {
        size = 20,
        open_mapping = [[<c-\>]],
        shade_filetypes = {},
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        direction = 'horizontal',
        close_on_exit = true,
        shell = vim.o.shell,
        auto_scroll = true,
      }

      -- Set up keybindings to open different terminals
      vim.api.nvim_set_keymap('n', '<leader>1', ':ToggleTerm 1<CR>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<leader>2', ':ToggleTerm 2<CR>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<leader>3', ':ToggleTerm 3<CR>', { noremap = true, silent = true })

      -- Set up keybindings to close the terminals
      vim.api.nvim_set_keymap('t', '<leader>x', [[<C-\><C-n>:ToggleTerm<CR>]], { noremap = true, silent = true })
    end
  }
}

