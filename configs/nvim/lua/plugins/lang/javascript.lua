-- =============================================================================
-- Vesemir JavaScript/TypeScript Language Configuration
-- JS/TS-specific settings, keymaps, and plugins
-- =============================================================================

return {
    -- =============================================================================
    -- JavaScript/TypeScript Language Server
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
        },
        config = function()
            local lspconfig = require("lspconfig")
            
            -- Configure TypeScript/JavaScript LSP
            lspconfig.tsserver.setup({
                settings = {
                    typescript = {
                        inlayHints = {
                            enabled = true,
                        },
                        suggest = {
                            completeFunctionCalls = true,
                        },
                    },
                    javascript = {
                        inlayHints = {
                            enabled = true,
                        },
                        suggest = {
                            completeFunctionCalls = true,
                        },
                    },
                },
                on_attach = function(client, bufnr)
                    -- Disable formatting in favor of other tools
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end,
            })
            
            -- Configure ESLint LSP if available
            local eslint_available = false
            for _, server in ipairs(require("mason-lspconfig").get_installed_servers()) do
                if server == "eslint" then
                    eslint_available = true
                    break
                end
            end
            
            if eslint_available then
                lspconfig.eslint.setup({
                    settings = {
                        codeActionOnSave = {
                            enable = true,
                            mode = "all",
                        },
                        format = true,
                    },
                })
            end
        end,
    },

    -- =============================================================================
    -- JavaScript/TypeScript Debugging
    -- =============================================================================
    {
        "mfussenegger/nvim-dap",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "theHamsta/nvim-dap-virtual-text",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            
            -- Node.js debugger configuration
            dap.adapters.node2 = {
                type = "executable",
                command = "node",
                args = { vim.fn.stdpath("data") .. "/mason/packages/node-debug2-adapter/out/src/nodeDebug.js" },
            }
            
            dap.configurations.javascript = {
                {
                    name = "Launch",
                    type = "node2",
                    request = "launch",
                    program = "${file}",
                    cwd = vim.fn.getcwd(),
                    sourceMaps = true,
                    protocol = "inspector",
                    console = "integratedTerminal",
                },
                {
                    name = "Attach to process",
                    type = "node2",
                    request = "attach",
                    processId = function()
                        return vim.fn.input("Process ID: ")
                    end,
                },
            }
            
            dap.configurations.typescript = dap.configurations.javascript
            dap.configurations.javascriptreact = dap.configurations.javascript
            dap.configurations.typescriptreact = dap.configurations.javascript
        end,
    },

    -- =============================================================================
    -- JavaScript/TypeScript Testing
    -- =============================================================================
    {
        "nvim-neotest/neotest",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-treesitter/nvim-treesitter",
            "nvim-neotest/neotest-jest",
        },
        config = function()
            require("neotest").setup({
                adapters = {
                    require("neotest-jest")({
                        jestCommand = "npm test --",
                        jestConfigFile = "jest.config.js",
                        env = { CI = true },
                        cwd = function()
                            return vim.fn.getcwd()
                        end,
                    }),
                },
            })
        end,
    },

    -- =============================================================================
    -- JavaScript/TypeScript Formatting
    -- =============================================================================
    {
        "stevearc/conform.nvim",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    javascript = { "prettier" },
                    typescript = { "prettier" },
                    javascriptreact = { "prettier" },
                    typescriptreact = { "prettier" },
                },
                format_on_save = {
                    pattern = { "*.js", "*.ts", "*.jsx", "*.tsx" },
                    timeout_ms = 500,
                },
            })
        end,
    },

    -- =============================================================================
    -- JavaScript/TypeScript Linting
    -- =============================================================================
    {
        "mfussenegger/nvim-lint",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        config = function()
            require("lint").linters_by_ft = {
                javascript = { "eslint" },
                typescript = { "eslint" },
                javascriptreact = { "eslint" },
                typescriptreact = { "eslint" },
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
    -- JavaScript/TypeScript Snippets
    -- =============================================================================
    {
        "L3MON4D3/LuaSnip",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
        end,
    },

    -- =============================================================================
    -- JavaScript/TypeScript Keymaps
    -- =============================================================================
    {
        "neovim/nvim-lspconfig",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        config = function()
            local utils = require("core.utils")
            
            -- JavaScript/TypeScript-specific keymaps
            utils.map("n", "<leader>jr", ":!node %<CR>", { desc = "Run JavaScript file" })
            utils.map("n", "<leader>tr", ":!ts-node %<CR>", { desc = "Run TypeScript file" })
            utils.map("n", "<leader>jt", ":!npm test<CR>", { desc = "Run tests" })
            utils.map("n", "<leader>jb", ":!npm run build<CR>", { desc = "Build project" })
            utils.map("n", "<leader>jd", ":!npm run dev<CR>", { desc = "Start dev server" })
            utils.map("n", "<leader>ji", ":!npm install <C-R>=expand('<cword>')<CR><CR>", { desc = "Install npm package" })
            utils.map("n", "<leader>ju", ":!npm update <C-R>=expand('<cword>')<CR><CR>", { desc = "Update npm package" })
            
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
    -- JavaScript/TypeScript Environment
    -- =============================================================================
    {
        "vuki656/package-info.nvim",
        ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
        dependencies = {
            "MunifTanjim/nui.nvim",
        },
        config = function()
            require("package-info").setup({
                colors = {
                    up_to_date = "#3C4048",
                    outdated = "#d19a66",
                },
                icons = {
                    enable = true,
                    style = {
                        up_to_date = "|",
                        outdated = "|",
                    },
                },
                autostart = true,
                hide_up_to_date = false,
                hide_unstable_versions = false,
            })
        end,
    },
}
