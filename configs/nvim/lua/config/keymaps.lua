-- Neovim keymaps configuration

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- =============================================================================
-- General Keymaps
-- =============================================================================

-- Better escape
keymap("i", "jk", "<ESC>", opts)
keymap("i", "kj", "<ESC>", opts)

-- Better navigation
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Resize windows
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Move text up and down
keymap("n", "<A-j>", ":m .+1<CR>==", opts)
keymap("n", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- Stay in indent mode
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Move to beginning/end of line
keymap("n", "B", "^", opts)
keymap("n", "E", "$", opts)

-- =============================================================================
-- Buffer Management
-- =============================================================================

-- Close buffer
keymap("n", "<leader>c", ":bdelete<CR>", opts)

-- Next/Previous buffer
keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)

-- =============================================================================
-- Search and Replace
-- =============================================================================

-- Clear search highlights
keymap("n", "<leader>h", ":nohlsearch<CR>", opts)

-- Search and replace
keymap("n", "<leader>r", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>", opts)

-- =============================================================================
-- File Operations
-- =============================================================================

-- Save file
keymap("n", "<C-s>", ":w<CR>", opts)
keymap("i", "<C-s>", "<ESC>:w<CR>", opts)

-- Quit
keymap("n", "<C-q>", ":q<CR>", opts)

-- =============================================================================
-- Terminal
-- =============================================================================

-- Open terminal
keymap("n", "<leader>t", ":terminal<CR>", opts)

-- Exit terminal mode
keymap("t", "<ESC>", "<C-\\><C-n>", opts)