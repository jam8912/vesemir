-- =============================================================================
-- Vesemir Lua Language Configuration
-- Lua-specific settings, keymaps, and plugins
-- =============================================================================

return {
    -- =============================================================================
    -- Lua Language Server
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = "lua",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
        },
        config = function()
            local lspconfig = require("lspconfig")
            
            -- Configure lua_ls
            lspconfig.lua_ls.setup({
                settings = {
                    Lua = {
                        runtime = {
                            version = "LuaJIT",
                        },
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            library = vim.api.nvim_get_runtime_file("", true),
                            checkThirdParty = false,
                        },
                        telemetry = {
                            enable = false,
                        },
                    },
                },
                on_attach = function(client, bufnr)
                    -- Disable formatting in favor of other tools
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end,
            })
        end,
    },

    -- =============================================================================
    -- Lua Debugging
    -- =============================================================================
    {
        "mfussenegger/nvim-dap",
        ft = "lua",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "theHamsta/nvim-dap-virtual-text",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            
            -- Lua debugger configuration
            dap.adapters.lldb = {
                type = "executable",
                command = "lldb-vscode",
                name = "lldb",
            }
            
            dap.configurations.lua = {
                {
                    name = "Launch",
                    type = "lldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                    args = {},
                },
            }
        end,
    },

    -- =============================================================================
    -- Lua Testing
    -- =============================================================================
    {
        "nvim-neotest/neotest",
        ft = "lua",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-treesitter/nvim-treesitter",
            "nvim-neotest/neotest-plenary",
        },
        config = function()
            require("neotest").setup({
                adapters = {
                    require("neotest-plenary"),
                },
            })
        end,
    },

    -- =============================================================================
    -- Lua Formatting
    -- =============================================================================
    {
        "stevearc/conform.nvim",
        ft = "lua",
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    lua = { "stylua" },
                },
                format_on_save = {
                    pattern = "*.lua",
                    timeout_ms = 500,
                },
            })
        end,
    },

    -- =============================================================================
    -- Lua Linting
    -- =============================================================================
    {
        "mfussenegger/nvim-lint",
        ft = "lua",
        config = function()
            require("lint").linters_by_ft = {
                lua = { "luacheck" },
            }
            
            -- Auto-lint on save
            vim.api.nvim_create_autocmd({ "BufWritePost" }, {
                callback = function()
                    require("lint").try_lint()
                end,
            })
        end,
    },

    -- =============================================================================
    -- Lua Snippets
    -- =============================================================================
    {
        "L3MON4D3/LuaSnip",
        ft = "lua",
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
        end,
    },

    -- =============================================================================
    -- Lua Keymaps
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = "lua",
        config = function()
            local utils = require("core.utils")
            
            -- Lua-specific keymaps
            utils.map("n", "<leader>lr", ":!lua %<CR>", { desc = "Run Lua file" })
            utils.map("n", "<leader>lt", ":!busted %<CR>", { desc = "Run Lua tests" })
            utils.map("n", "<leader>lf", ":!stylua %<CR>", { desc = "Format Lua file" })
            utils.map("n", "<leader>lc", ":!luacheck %<CR>", { desc = "Check Lua file" })
            utils.map("n", "<leader>li", ":!luarocks install <C-R>=expand('<cword>')<CR><CR>", { desc = "Install Lua package" })
            utils.map("n", "<leader>lu", ":!luarocks update<CR>", { desc = "Update Lua packages" })
            
            -- Debug keymaps
            utils.map("n", "<leader>db", ":lua require('dap').toggle_breakpoint()<CR>", { desc = "Toggle breakpoint" })
            utils.map("n", "<leader>dc", ":lua require('dap').continue()<CR>", { desc = "Continue debugging" })
            utils.map("n", "<leader>ds", ":lua require('dap').step_over()<CR>", { desc = "Step over" })
            utils.map("n", "<leader>di", ":lua require('dap').step_into()<CR>", { desc = "Step into" })
            utils.map("n", "<leader>do", ":lua require('dap').step_out()<CR>", { desc = "Step out" })
            utils.map("n", "<leader>dr", ":lua require('dap').repl.toggle()<CR>", { desc = "Toggle REPL" })
            
            -- Test keymaps
            utils.map("n", "<leader>tt", ":lua require('neotest').run.run()<CR>", { desc = "Run test" })
            utils.map("n", "<leader>tf", ":lua require('neotest').run.run(vim.fn.expand('%'))<CR>", { desc = "Run test file" })
            utils.map("n", "<leader>td", ":lua require('neotest').run.run({strategy = 'dap'})<CR>", { desc = "Debug test" })
            utils.map("n", "<leader>ts", ":lua require('neotest').summary.toggle()<CR>", { desc = "Toggle test summary" })
            utils.map("n", "<leader>to", ":lua require('neotest').output.open()<CR>", { desc = "Open test output" })
        end,
    },

    -- =============================================================================
    -- Lua Environment
    -- =============================================================================
    {
        "folke/neodev.nvim",
        ft = "lua",
        config = function()
            require("neodev").setup({
                library = {
                    plugins = { "nvim-dap-ui" },
                    types = true,
                },
            })
        end,
    },
}
