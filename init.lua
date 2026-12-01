-- Keep the separately installed Copilot package inactive.
vim.g.copilot_enabled = false

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
vim.fn.setenv("DOTNET_ROOT", "/usr/local/share/dotnet")


require("vim-options")
require("lazy").setup("plugins")
