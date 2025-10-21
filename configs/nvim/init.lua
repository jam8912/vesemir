-- Neovim From Scratch - Main Entry Point
-- This is the main entry point for the Neovim configuration

-- Set up the leader key before any plugins are loaded
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load core configuration modules
require("config.options")
require("config.keymaps")
require("config.autocommands")
require("config.lazy")

-- Load custom modules
require("core.utils")
require("core.commands")

-- Load plugin configurations
require("plugins.core")
require("plugins.lsp")
require("plugins.ui")
require("plugins.editing")
require("plugins.git")
require("plugins.tools")

-- Load language-specific configurations
require("plugins.lang.python")
require("plugins.lang.javascript")
require("plugins.lang.rust")
require("plugins.lang.lua")

-- Load after configurations (overrides)
-- These are loaded last to override plugin defaults