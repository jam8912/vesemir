-- =============================================================================
-- Vesemir Neovim Core Utilities
-- Essential utility functions and helpers for development
-- =============================================================================

local M = {}

-- =============================================================================
-- Utility Functions
-- =============================================================================

-- Check if a plugin is available
function M.has(plugin)
    local ok, lazy_config = pcall(require, "lazy.core.config")
    if not ok then
        return false
    end
    return lazy_config.plugins[plugin] ~= nil
end

-- Check if a feature is available
function M.has_feature(feature)
    return vim.fn.has(feature) == 1
end

-- Check if a command exists
function M.has_command(command)
    return vim.fn.exists(":" .. command) == 2
end

-- Check if a variable exists
function M.has_var(var)
    return vim.fn.exists("g:" .. var) == 1
end

-- Get the operating system
function M.get_os()
    if vim.fn.has("win32") == 1 then
        return "windows"
    elseif vim.fn.has("macunix") == 1 then
        return "macos"
    elseif vim.fn.has("unix") == 1 then
        return "linux"
    else
        return "unknown"
    end
end

-- Check if running in WSL
function M.is_wsl()
    return vim.fn.has("wsl") == 1
end

-- =============================================================================
-- File and Path Utilities
-- =============================================================================

-- Get the current file's directory
function M.get_current_dir()
    return vim.fn.expand("%:p:h")
end

-- Get the current file's name
function M.get_current_file()
    return vim.fn.expand("%:t")
end

-- Get the current file's extension
function M.get_current_extension()
    return vim.fn.expand("%:e")
end

-- Check if file exists
function M.file_exists(path)
    return vim.fn.filereadable(path) == 1
end

-- Check if directory exists
function M.dir_exists(path)
    return vim.fn.isdirectory(path) == 1
end

-- Create directory if it doesn't exist
function M.mkdir(path)
    if not M.dir_exists(path) then
        local result = vim.fn.mkdir(path, "p")
        if result == 0 then
            M.error("Failed to create directory: " .. path)
            return false
        end
    end
    return true
end

-- =============================================================================
-- Buffer Utilities
-- =============================================================================

-- Get current buffer number
function M.get_current_buf()
    return vim.api.nvim_get_current_buf()
end

-- Get current window
function M.get_current_win()
    return vim.api.nvim_get_current_win()
end

-- Get current tab
function M.get_current_tab()
    return vim.api.nvim_get_current_tabpage()
end

-- Check if buffer is modified
function M.is_buffer_modified()
    return vim.bo.modified
end

-- Check if buffer is readonly
function M.is_buffer_readonly()
    return vim.bo.readonly
end

-- =============================================================================
-- String Utilities
-- =============================================================================

-- Trim whitespace
function M.trim(str)
    return str:match("^%s*(.-)%s*$")
end

-- Split string by delimiter
function M.split(str, delimiter)
    local result = {}
    local pattern = "(.-)" .. delimiter
    local last_end = 1
    local s, e, cap = str:find(pattern, 1)
    while s do
        if s ~= 1 or cap ~= "" then
            table.insert(result, cap)
        end
        last_end = e + 1
        s, e, cap = str:find(pattern, last_end)
    end
    if last_end <= #str then
        cap = str:sub(last_end)
        table.insert(result, cap)
    end
    return result
end

-- Join table with delimiter
function M.join(tbl, delimiter)
    return table.concat(tbl, delimiter)
end

-- =============================================================================
-- Table Utilities
-- =============================================================================

-- Check if table contains value
function M.contains(tbl, value)
    for _, v in pairs(tbl) do
        if v == value then
            return true
        end
    end
    return false
end

-- Get table length
function M.table_length(tbl)
    local count = 0
    for _ in pairs(tbl) do
        count = count + 1
    end
    return count
end

-- Deep copy table
function M.deep_copy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == "table" then
        copy = {}
        for orig_key, orig_value in next, orig, nil do
            copy[M.deep_copy(orig_key)] = M.deep_copy(orig_value)
        end
        setmetatable(copy, M.deep_copy(getmetatable(orig)))
    else
        copy = orig
    end
    return copy
end

-- =============================================================================
-- Color Utilities
-- =============================================================================

-- Get highlight group colors
function M.get_highlight_colors(group)
    local hl = vim.api.nvim_get_hl_by_name(group, true)
    if hl.foreground then
        hl.foreground = string.format("#%06x", hl.foreground)
    end
    if hl.background then
        hl.background = string.format("#%06x", hl.background)
    end
    return hl
end

-- Create highlight group
function M.create_highlight(group, colors)
    vim.api.nvim_set_hl(0, group, colors)
end

-- =============================================================================
-- Notification Utilities
-- =============================================================================

-- Show notification
function M.notify(message, level, opts)
    level = level or vim.log.levels.INFO
    opts = opts or {}
    
    if M.has("notify") then
        require("notify")(message, level, opts)
    else
        vim.notify(message, level, opts)
    end
end

-- Show info notification
function M.info(message, opts)
    M.notify(message, vim.log.levels.INFO, opts)
end

-- Show warning notification
function M.warn(message, opts)
    M.notify(message, vim.log.levels.WARN, opts)
end

-- Show error notification
function M.error(message, opts)
    M.notify(message, vim.log.levels.ERROR, opts)
end

-- =============================================================================
-- Keymap Utilities
-- =============================================================================

-- Create keymap with options
function M.map(mode, lhs, rhs, opts)
    opts = opts or {}
    opts.noremap = opts.noremap ~= false
    opts.silent = opts.silent ~= false
    vim.keymap.set(mode, lhs, rhs, opts)
end

-- Create buffer-local keymap
function M.buf_map(bufnr, mode, lhs, rhs, opts)
    opts = opts or {}
    opts.noremap = opts.noremap ~= false
    opts.silent = opts.silent ~= false
    opts.buffer = bufnr
    vim.keymap.set(mode, lhs, rhs, opts)
end

-- =============================================================================
-- Autocommand Utilities
-- =============================================================================

-- Create autocommand group
function M.create_augroup(name, clear)
    clear = clear or false
    return vim.api.nvim_create_augroup(name, { clear = clear })
end

-- Create autocommand
function M.create_autocmd(event, opts)
    vim.api.nvim_create_autocmd(event, opts)
end

-- =============================================================================
-- Terminal Utilities
-- =============================================================================

-- Open terminal in current buffer
function M.open_terminal()
    vim.cmd("terminal")
end

-- Open terminal in new tab
function M.open_terminal_tab()
    vim.cmd("tabnew | terminal")
end

-- Open terminal in split
function M.open_terminal_split()
    vim.cmd("split | terminal")
end

-- Open terminal in vsplit
function M.open_terminal_vsplit()
    vim.cmd("vsplit | terminal")
end

-- =============================================================================
-- Git Utilities
-- =============================================================================

-- Check if in git repository
function M.is_git_repo()
    return vim.fn.system("git rev-parse --is-inside-work-tree"):match("true") ~= nil
end

-- Get git root directory
function M.get_git_root()
    if M.is_git_repo() then
        return vim.fn.system("git rev-parse --show-toplevel"):gsub("\n", "")
    end
    return nil
end

-- Get current git branch
function M.get_git_branch()
    if M.is_git_repo() then
        return vim.fn.system("git branch --show-current"):gsub("\n", "")
    end
    return nil
end

-- =============================================================================
-- Development Utilities
-- =============================================================================

-- Format current buffer
function M.format_buffer()
    if M.has("conform") then
        require("conform").format()
    elseif M.has("null-ls") then
        vim.lsp.buf.format()
    else
        vim.lsp.buf.format()
    end
end

-- Format on save
function M.setup_format_on_save()
    M.create_autocmd("BufWritePre", {
        group = M.create_augroup("format_on_save", true),
        callback = function()
            M.format_buffer()
        end,
    })
end

-- =============================================================================
-- Debug Utilities
-- =============================================================================

-- Print table contents
function M.print_table(tbl, indent)
    indent = indent or 0
    local spaces = string.rep("  ", indent)
    
    for k, v in pairs(tbl) do
        if type(v) == "table" then
            print(spaces .. tostring(k) .. ":")
            M.print_table(v, indent + 1)
        else
            print(spaces .. tostring(k) .. ": " .. tostring(v))
        end
    end
end

-- Debug print
function M.debug(...)
    if vim.g.debug then
        print("[DEBUG]", ...)
    end
end

-- =============================================================================
-- Error Handling Utilities
-- =============================================================================

-- Safe require with error handling
function M.safe_require(module)
    local ok, result = pcall(require, module)
    if not ok then
        M.error("Failed to require module: " .. module .. " - " .. tostring(result))
        return nil
    end
    return result
end

-- Error logging
function M.error(message)
    vim.notify(message, vim.log.levels.ERROR, { title = "Vesemir Error" })
end

-- Warning logging
function M.warn(message)
    vim.notify(message, vim.log.levels.WARN, { title = "Vesemir Warning" })
end

-- Info logging
function M.info(message)
    vim.notify(message, vim.log.levels.INFO, { title = "Vesemir Info" })
end

return M
