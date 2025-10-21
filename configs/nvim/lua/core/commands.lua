-- =============================================================================
-- Vesemir Neovim Core Commands
-- Custom commands for development workflow
-- =============================================================================

local M = {}
local utils = require("core.utils")

-- =============================================================================
-- File Management Commands
-- =============================================================================

-- Create new file and directory if needed
-- Prompts user for file path and creates parent directories as needed
function M.create_file()
    local file_path = vim.fn.input("File path: ")
    if file_path ~= "" then
        local dir = vim.fn.fnamemodify(file_path, ":h")
        if not utils.dir_exists(dir) then
            if not utils.mkdir(dir) then
                utils.error("Failed to create directory: " .. dir)
                return
            end
        end
        vim.cmd("edit " .. file_path)
    end
end

-- Save file and create directory if needed
-- Creates parent directories if they don't exist before saving
function M.save_file()
    local file_path = vim.fn.expand("%:p")
    local dir = vim.fn.fnamemodify(file_path, ":h")
    if not utils.dir_exists(dir) then
        if not utils.mkdir(dir) then
            utils.error("Failed to create directory: " .. dir)
            return
        end
    end
    vim.cmd("write")
end

-- =============================================================================
-- Buffer Management Commands
-- =============================================================================

-- Close all buffers except current
function M.close_other_buffers()
    local current_buf = utils.get_current_buf()
    local buffers = vim.api.nvim_list_bufs()
    
    for _, buf in ipairs(buffers) do
        if buf ~= current_buf and vim.api.nvim_buf_is_loaded(buf) then
            vim.api.nvim_buf_delete(buf, { force = true })
        end
    end
end

-- Close all buffers
function M.close_all_buffers()
    local buffers = vim.api.nvim_list_bufs()
    
    for _, buf in ipairs(buffers) do
        if vim.api.nvim_buf_is_loaded(buf) then
            vim.api.nvim_buf_delete(buf, { force = true })
        end
    end
end

-- =============================================================================
-- Window Management Commands
-- =============================================================================

-- Maximize current window
function M.maximize_window()
    vim.cmd("wincmd |")
    vim.cmd("wincmd _")
end

-- Equalize window sizes
function M.equalize_windows()
    vim.cmd("wincmd =")
end

-- =============================================================================
-- Git Commands
-- =============================================================================

-- Git status
function M.git_status()
    if utils.is_git_repo() then
        vim.cmd("Git status")
    else
        utils.warn("Not in a git repository")
    end
end

-- Git log
function M.git_log()
    if utils.is_git_repo() then
        vim.cmd("Git log --oneline")
    else
        utils.warn("Not in a git repository")
    end
end

-- Git diff
function M.git_diff()
    if utils.is_git_repo() then
        vim.cmd("Git diff")
    else
        utils.warn("Not in a git repository")
    end
end

-- Git blame
function M.git_blame()
    if utils.is_git_repo() then
        vim.cmd("Git blame")
    else
        utils.warn("Not in a git repository")
    end
end

-- =============================================================================
-- Development Commands
-- =============================================================================

-- Format current buffer
function M.format()
    utils.format_buffer()
end

-- Run linter
function M.lint()
    if utils.has("lint") then
        require("lint").try_lint()
    else
        utils.warn("Linter not available")
    end
end

-- Run formatter
function M.format_code()
    if utils.has("conform") then
        require("conform").format()
    else
        vim.lsp.buf.format()
    end
end

-- =============================================================================
-- Terminal Commands
-- =============================================================================

-- Open terminal in current directory
function M.open_terminal()
    utils.open_terminal()
end

-- Open terminal in new tab
function M.open_terminal_tab()
    utils.open_terminal_tab()
end

-- Open terminal in split
function M.open_terminal_split()
    utils.open_terminal_split()
end

-- Open terminal in vsplit
function M.open_terminal_vsplit()
    utils.open_terminal_vsplit()
end

-- =============================================================================
-- Project Commands
-- =============================================================================

-- Find files in project
function M.find_files()
    if utils.has("telescope") then
        require("telescope.builtin").find_files()
    else
        vim.cmd("Files")
    end
end

-- Find text in project
function M.find_text()
    if utils.has("telescope") then
        require("telescope.builtin").live_grep()
    else
        vim.cmd("Rg")
    end
end

-- Find buffers
function M.find_buffers()
    if utils.has("telescope") then
        require("telescope.builtin").buffers()
    else
        vim.cmd("Buffers")
    end
end

-- =============================================================================
-- Utility Commands
-- =============================================================================

-- Toggle line numbers
function M.toggle_line_numbers()
    if vim.wo.number then
        vim.wo.number = false
        vim.wo.relativenumber = false
    else
        vim.wo.number = true
        vim.wo.relativenumber = true
    end
end

-- Toggle wrap
function M.toggle_wrap()
    vim.wo.wrap = not vim.wo.wrap
end

-- Toggle spell check
function M.toggle_spell()
    vim.wo.spell = not vim.wo.spell
end

-- Clear search highlights
function M.clear_search()
    vim.cmd("nohlsearch")
end

-- =============================================================================
-- Debug Commands
-- =============================================================================

-- Toggle debug mode
function M.toggle_debug()
    vim.g.debug = not vim.g.debug
    utils.info("Debug mode: " .. (vim.g.debug and "ON" or "OFF"))
end

-- Print current buffer info
function M.print_buffer_info()
    local buf = utils.get_current_buf()
    local win = utils.get_current_win()
    local tab = utils.get_current_tab()
    
    print("Buffer:", buf)
    print("Window:", win)
    print("Tab:", tab)
    print("Modified:", utils.is_buffer_modified())
    print("Readonly:", utils.is_buffer_readonly())
end

-- =============================================================================
-- Setup Commands
-- =============================================================================

function M.setup()
    -- File management commands
    vim.api.nvim_create_user_command("CreateFile", M.create_file, {})
    vim.api.nvim_create_user_command("SaveFile", M.save_file, {})
    
    -- Buffer management commands
    vim.api.nvim_create_user_command("CloseOtherBuffers", M.close_other_buffers, {})
    vim.api.nvim_create_user_command("CloseAllBuffers", M.close_all_buffers, {})
    
    -- Window management commands
    vim.api.nvim_create_user_command("MaximizeWindow", M.maximize_window, {})
    vim.api.nvim_create_user_command("EqualizeWindows", M.equalize_windows, {})
    
    -- Git commands
    vim.api.nvim_create_user_command("GitStatus", M.git_status, {})
    vim.api.nvim_create_user_command("GitLog", M.git_log, {})
    vim.api.nvim_create_user_command("GitDiff", M.git_diff, {})
    vim.api.nvim_create_user_command("GitBlame", M.git_blame, {})
    
    -- Development commands
    vim.api.nvim_create_user_command("Format", M.format, {})
    vim.api.nvim_create_user_command("Lint", M.lint, {})
    vim.api.nvim_create_user_command("FormatCode", M.format_code, {})
    
    -- Terminal commands
    vim.api.nvim_create_user_command("Terminal", M.open_terminal, {})
    vim.api.nvim_create_user_command("TerminalTab", M.open_terminal_tab, {})
    vim.api.nvim_create_user_command("TerminalSplit", M.open_terminal_split, {})
    vim.api.nvim_create_user_command("TerminalVsplit", M.open_terminal_vsplit, {})
    
    -- Project commands
    vim.api.nvim_create_user_command("FindFiles", M.find_files, {})
    vim.api.nvim_create_user_command("FindText", M.find_text, {})
    vim.api.nvim_create_user_command("FindBuffers", M.find_buffers, {})
    
    -- Utility commands
    vim.api.nvim_create_user_command("ToggleLineNumbers", M.toggle_line_numbers, {})
    vim.api.nvim_create_user_command("ToggleWrap", M.toggle_wrap, {})
    vim.api.nvim_create_user_command("ToggleSpell", M.toggle_spell, {})
    vim.api.nvim_create_user_command("ClearSearch", M.clear_search, {})
    
    -- Debug commands
    vim.api.nvim_create_user_command("ToggleDebug", M.toggle_debug, {})
    vim.api.nvim_create_user_command("PrintBufferInfo", M.print_buffer_info, {})
end

return M
