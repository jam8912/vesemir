-- =============================================================================
-- Vesemir Python Language Configuration
-- Python-specific settings, keymaps, and plugins
-- =============================================================================

return {
    -- =============================================================================
    -- Python Language Server
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = "python",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
        },
        config = function()
            local lspconfig = require("lspconfig")
            local mason_lspconfig = require("mason-lspconfig")
            
            -- Configure Pyright
            lspconfig.pyright.setup({
                settings = {
                    python = {
                        analysis = {
                            typeCheckingMode = "basic",
                            autoSearchPaths = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode = "workspace",
                        },
                    },
                },
                on_attach = function(client, bufnr)
                    -- Disable formatting in favor of other tools
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end,
            })
            
            -- Configure pylsp if available
            local pylsp_available = false
            for _, server in ipairs(mason_lspconfig.get_installed_servers()) do
                if server == "pylsp" then
                    pylsp_available = true
                    break
                end
            end
            
            if pylsp_available then
                lspconfig.pylsp.setup({
                    settings = {
                        pylsp = {
                            plugins = {
                                pycodestyle = {
                                    enabled = true,
                                    maxLineLength = 88,
                                },
                                pyflakes = {
                                    enabled = true,
                                },
                                pylint = {
                                    enabled = false,
                                },
                                autopep8 = {
                                    enabled = false,
                                },
                                yapf = {
                                    enabled = false,
                                },
                                black = {
                                    enabled = true,
                                    line_length = 88,
                                },
                                isort = {
                                    enabled = true,
                                },
                            },
                        },
                    },
                })
            end
        end,
    },

    -- =============================================================================
    -- Python Debugging
    -- =============================================================================
    {
        "mfussenegger/nvim-dap",
        ft = "python",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "theHamsta/nvim-dap-virtual-text",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            
            -- Python debugger configuration
            dap.adapters.python = {
                type = "executable",
                command = "python",
                args = { "-m", "debugpy.adapter" },
            }
            
            dap.configurations.python = {
                {
                    type = "python",
                    request = "launch",
                    name = "Launch file",
                    program = "${file}",
                    console = "integratedTerminal",
                },
                {
                    type = "python",
                    request = "launch",
                    name = "Launch file with args",
                    program = "${file}",
                    args = function()
                        local args = vim.fn.input("Arguments: ")
                        return vim.split(args, " ")
                    end,
                    console = "integratedTerminal",
                },
                {
                    type = "python",
                    request = "attach",
                    name = "Attach to process",
                    processId = function()
                        return vim.fn.input("Process ID: ")
                    end,
                    console = "integratedTerminal",
                },
            }
            
            -- DAP UI configuration
            dapui.setup({
                layouts = {
                    {
                        elements = {
                            "scopes",
                            "breakpoints",
                            "stacks",
                            "watches",
                        },
                        size = 40,
                        position = "left",
                    },
                    {
                        elements = {
                            "repl",
                            "console",
                        },
                        size = 10,
                        position = "bottom",
                    },
                },
            })
            
            -- Auto open/close DAP UI
            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end
            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end
        end,
    },

    -- =============================================================================
    -- Python Testing
    -- =============================================================================
    {
        "nvim-neotest/neotest",
        ft = "python",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-treesitter/nvim-treesitter",
            "nvim-neotest/neotest-python",
        },
        config = function()
            require("neotest").setup({
                adapters = {
                    require("neotest-python")({
                        dap = { justMyCode = false },
                        args = { "--log-level", "DEBUG" },
                        runner = "pytest",
                    }),
                },
            })
        end,
    },

    -- =============================================================================
    -- Python Formatting
    -- =============================================================================
    {
        "stevearc/conform.nvim",
        ft = "python",
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    python = { "black", "isort" },
                },
                format_on_save = {
                    pattern = "*.py",
                    timeout_ms = 500,
                },
            })
        end,
    },

    -- =============================================================================
    -- Python Linting
    -- =============================================================================
    {
        "mfussenegger/nvim-lint",
        ft = "python",
        config = function()
            require("lint").linters_by_ft = {
                python = { "pylint", "flake8", "mypy" },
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
    -- Python Snippets
    -- =============================================================================
    {
        "L3MON4D3/LuaSnip",
        ft = "python",
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
        end,
    },

    -- =============================================================================
    -- Python Keymaps
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = "python",
        config = function()
            local utils = require("core.utils")
            
            -- Python-specific keymaps
            utils.map("n", "<leader>pr", ":!python %<CR>", { desc = "Run Python file" })
            utils.map("n", "<leader>pt", ":!python -m pytest %<CR>", { desc = "Run pytest on current file" })
            utils.map("n", "<leader>pf", ":!python -m pytest<CR>", { desc = "Run pytest on project" })
            utils.map("n", "<leader>pc", ":!python -c '<C-R>=getline(\".\")<CR>'<CR>", { desc = "Run current line as Python" })
            utils.map("n", "<leader>pi", ":!pip install <C-R>=expand('<cword>')<CR><CR>", { desc = "Install Python package" })
            utils.map("n", "<leader>pu", ":!pip install --upgrade <C-R>=expand('<cword>')<CR><CR>", { desc = "Upgrade Python package" })
            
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
    -- Python Environment
    -- =============================================================================
    {
        "AckslD/swenv.nvim",
        ft = "python",
        config = function()
            require("swenv").setup({
                get_venvs = function(venvs_path)
                    return require("swenv.api").get_venvs(venvs_path)
                end,
                venvs_path = vim.fn.expand("~/venvs"),
                post_set_venv = function()
                    vim.cmd("LspRestart")
                end,
            })
        end,
    },
}
