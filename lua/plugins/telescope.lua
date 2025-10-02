return {
  {
    "nvim-telescope/telescope-ui-select.nvim",
  },
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.5",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-live-grep-args.nvim" -- Add this line
    },
    config = function()
      require("telescope").setup({
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
          },
          live_grep_args = {     -- Add this block for live_grep_args configuration
            auto_quoting = true, -- enable/disable auto-quoting
          },
        },
      })
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<C-p>", builtin.find_files, {})
      vim.keymap.set("n", "<leader>bf", require("telescope").extensions.live_grep_args.live_grep_args, { noremap = true }) -- Update this line
      vim.keymap.set("n", "<leader>b", builtin.buffers, {})
      --vim.keymap.set("n", "<leader><leader>", builtin.oldfiles, {})
      vim.keymap.set("n", "<leader>gc", builtin.git_status, {})

      -- Direct buffer navigation without telescope picker
      local function next_buffer()
        local buffers = vim.fn.getbufinfo({ buflisted = 1 })
        if #buffers <= 1 then return end

        local current_buf = vim.fn.bufnr('%')
        local next_buf = nil

        for i, buf in ipairs(buffers) do
          if buf.bufnr == current_buf then
            next_buf = buffers[i + 1] or buffers[1]
            break
          end
        end

        if next_buf then
          vim.cmd('buffer ' .. next_buf.bufnr)
        end
      end

      local function prev_buffer()
        local buffers = vim.fn.getbufinfo({ buflisted = 1 })
        if #buffers <= 1 then return end

        local current_buf = vim.fn.bufnr('%')
        local prev_buf = nil

        for i, buf in ipairs(buffers) do
          if buf.bufnr == current_buf then
            prev_buf = buffers[i - 1] or buffers[#buffers]
            break
          end
        end

        if prev_buf then
          vim.cmd('buffer ' .. prev_buf.bufnr)
        end
      end

      -- Map leader q to cycle through buffers
      vim.keymap.set('n', '<leader>q', next_buffer, { desc = "Next buffer" })
      vim.keymap.set('n', '<leader>Q', prev_buffer, { desc = "Previous buffer" })

      -- Or if you prefer arrow keys after leader q:
      -- vim.keymap.set('n', '<leader>q<Down>', next_buffer, { desc = "Next buffer" })
      -- vim.keymap.set('n', '<leader>q<Up>', prev_buffer, { desc = "Previous buffer" })

      require("telescope").load_extension("ui-select")
      require("telescope").load_extension("live_grep_args") -- Load the live_grep_args extension
    end,
  },
}
