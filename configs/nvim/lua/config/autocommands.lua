-- Neovim autocommands configuration

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- =============================================================================
-- General Autocommands
-- =============================================================================

-- Highlight on yank
local highlight_group = augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank()
    end,
    group = highlight_group,
    pattern = "*",
})

-- =============================================================================
-- File Type Specific
-- =============================================================================

-- Set filetype for specific files
autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "*.zsh",
    command = "set filetype=zsh",
})

autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "*.fish",
    command = "set filetype=fish",
})

-- =============================================================================
-- Formatting
-- =============================================================================

-- Auto format on save for specific file types
local format_group = augroup("AutoFormat", { clear = true })
autocmd("BufWritePre", {
    group = format_group,
    pattern = { "*.lua", "*.py", "*.js", "*.ts", "*.json" },
    callback = function()
        vim.lsp.buf.format()
    end,
})

-- =============================================================================
-- Window Management
-- =============================================================================

-- Auto resize windows
autocmd("VimResized", {
    command = "wincmd =",
})

-- =============================================================================
-- Cursor Management
-- =============================================================================

-- Restore cursor position
autocmd("BufReadPost", {
    command = "silent! normal! g`\"zv",
})