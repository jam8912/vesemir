-- =============================================================================
-- Vesemir Lazy.nvim Configuration
-- This file configures the Lazy.nvim plugin manager for optimal performance
-- =============================================================================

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

require("lazy").setup({
  -- Import all plugin configurations
  { import = "plugins.core" },
  { import = "plugins.lsp" },
  { import = "plugins.ui" },
  { import = "plugins.editing" },
  { import = "plugins.git" },
  { import = "plugins.tools" },
  { import = "plugins.lang.python" },
  { import = "plugins.lang.javascript" },
  { import = "plugins.lang.rust" },
  { import = "plugins.lang.lua" },
}, {
  -- Lazy.nvim options
  defaults = {
    lazy = true, -- Enable lazy loading for better performance
    version = "*", -- Install latest version
  },
  install = {
    colorscheme = { "tokyonight" },
  },
  checker = {
    enabled = true,
    notify = false,
  },
  change_detection = {
    notify = false,
  },
  performance = {
    rtp = {
      -- disable some rtp plugins for better performance
      disabled_plugins = {
        "gzip",
        "matchit",
        "matchparen",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
        "2html_plugin",
        "getscript",
        "getscriptPlugin",
        "logiPat",
        "rrhelper",
        "spellfile_plugin",
        "vimball",
        "vimballPlugin",
      },
    },
    cache = {
      enabled = true,
    },
    reset_packpath = true,
  },
})