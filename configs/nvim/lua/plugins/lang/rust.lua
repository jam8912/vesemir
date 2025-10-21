-- =============================================================================
-- Vesemir Rust Language Configuration
-- Rust-specific settings, keymaps, and plugins
-- =============================================================================

return {
    -- =============================================================================
    -- Rust Language Server
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = "rust",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
        },
        config = function()
            local lspconfig = require("lspconfig")
            
            -- Configure rust-analyzer
            lspconfig.rust_analyzer.setup({
                settings = {
                    ["rust-analyzer"] = {
                        cargo = {
                            allFeatures = true,
                        },
                        checkOnSave = {
                            command = "clippy",
                        },
                        inlayHints = {
                            enable = true,
                        },
                        procMacro = {
                            enable = true,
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
    -- Rust Debugging
    -- =============================================================================
    {
        "mfussenegger/nvim-dap",
        ft = "rust",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "theHamsta/nvim-dap-virtual-text",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            
            -- Rust debugger configuration
            dap.adapters.codelldb = {
                type = "server",
                port = "${port}",
                executable = {
                    command = "codelldb",
                    args = { "--port", "${port}" },
                },
            }
            
            dap.configurations.rust = {
                {
                    name = "Launch file",
                    type = "codelldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                },
                {
                    name = "Attach to process",
                    type = "codelldb",
                    request = "attach",
                    processId = function()
                        return vim.fn.input("Process ID: ")
                    end,
                },
            }
        end,
    },

    -- =============================================================================
    -- Rust Testing
    -- =============================================================================
    {
        "nvim-neotest/neotest",
        ft = "rust",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-treesitter/nvim-treesitter",
            "rouge8/neotest-rust",
        },
        config = function()
            require("neotest").setup({
                adapters = {
                    require("neotest-rust"),
                },
            })
        end,
    },

    -- =============================================================================
    -- Rust Formatting
    -- =============================================================================
    {
        "stevearc/conform.nvim",
        ft = "rust",
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    rust = { "rustfmt" },
                },
                format_on_save = {
                    pattern = "*.rs",
                    timeout_ms = 500,
                },
            })
        end,
    },

    -- =============================================================================
    -- Rust Linting
    -- =============================================================================
    {
        "mfussenegger/nvim-lint",
        ft = "rust",
        config = function()
            require("lint").linters_by_ft = {
                rust = { "cargo" },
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
    -- Rust Snippets
    -- =============================================================================
    {
        "L3MON4D3/LuaSnip",
        ft = "rust",
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
        end,
    },

    -- =============================================================================
    -- Rust Keymaps
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = "rust",
        config = function()
            local utils = require("core.utils")
            
            -- Rust-specific keymaps
            utils.map("n", "<leader>rr", ":!cargo run<CR>", { desc = "Run Rust project" })
            utils.map("n", "<leader>rb", ":!cargo build<CR>", { desc = "Build Rust project" })
            utils.map("n", "<leader>rt", ":!cargo test<CR>", { desc = "Run Rust tests" })
            utils.map("n", "<leader>rc", ":!cargo check<CR>", { desc = "Check Rust code" })
            utils.map("n", "<leader>rf", ":!cargo fmt<CR>", { desc = "Format Rust code" })
            utils.map("n", "<leader>rl", ":!cargo clippy<CR>", { desc = "Run Clippy" })
            utils.map("n", "<leader>rd", ":!cargo doc --open<CR>", { desc = "Open Rust docs" })
            utils.map("n", "<leader>ri", ":!cargo add <C-R>=expand('<cword>')<CR><CR>", { desc = "Add Rust dependency" })
            utils.map("n", "<leader>ru", ":!cargo update<CR>", { desc = "Update Rust dependencies" })
            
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
    -- Rust Environment
    -- =============================================================================
    {
        "saecki/crates.nvim",
        ft = "rust",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        config = function()
            require("crates").setup({
                src = {
                    cmp = {
                        enabled = true,
                    },
                },
                popup = {
                    border = "rounded",
                },
            })
        end,
    },
}
