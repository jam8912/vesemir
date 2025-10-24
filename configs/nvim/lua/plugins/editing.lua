-- Neovim From Scratch - Editing Plugins
-- Plugins for enhanced editing experience

return {
  -- Auto pairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      local autopairs = require("nvim-autopairs")
      autopairs.setup({
        check_ts = true,
        ts_config = {
          lua = { "string", "source" },
          javascript = { "string", "template_string" },
          java = false,
        },
        disable_filetype = { "TelescopePrompt", "spectre_panel" },
        fast_wrap = {
          map = "<M-e>",
          chars = { "{", "[", "(", '"', "'" },
          pattern = string.gsub([[ [%'%"%)%>%]%)%}%,] ]], "%s+", ""),
          offset = 0,
          end_key = "$",
          keys = "qwertyuiopzxcvbnmasdfghjkl",
          check_comma = true,
          highlight = "PmenuSel",
          highlight_grey = "LineNr",
        },
      })

      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      local cmp = require("cmp")
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },

  -- Comments
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    config = function()
      require("Comment").setup({
        pre_hook = function(ctx)
          local U = require("Comment.utils")

          local location = nil
          if ctx.ctype == U.ctype.block then
            location = require("ts_context_commentstring.utils").get_cursor_location()
          elseif ctx.cmotion == U.cmotion.v or ctx.cmotion == U.cmotion.V then
            location = require("ts_context_commentstring.utils").get_visual_start_location()
          end

          return require("ts_context_commentstring.internal").calculate_commentstring({
            key = ctx.ctype == U.ctype.line and "__default" or "__multiline",
            location = location,
          })
        end,
      })
    end,
  },

  -- Context commentstring
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    event = "VeryLazy",
  },

  -- Surround
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({
        keymaps = {
          insert = "<C-g>s",
          insert_line = "<C-g>S",
          normal = "ys",
          normal_cur = "ysl",
          normal_line = "yS",
          normal_cur_line = "ySl",
          visual = "S",
          visual_line = "gS",
          delete = "ds",
          change = "cs",
        },
      })
    end,
  },

  -- Multiple cursors
  {
    "mg979/vim-visual-multi",
    event = "VeryLazy",
  },

  -- Better escape
  {
    "max397574/better-escape.nvim",
    event = "InsertEnter",
    config = function()
      require("better_escape").setup({
        timeout = vim.o.timeoutlen,
        default_mappings = false,
        mappings = {
          i = {
            j = {
              k = "<Esc>",
              j = "<Esc>",
            },
          },
          c = {
            j = {
              k = "<Esc>",
              j = "<Esc>",
            },
          },
          t = {
            j = {
              k = "<C-\\><C-n>",
            },
          },
          v = {
            j = {
              k = "<Esc>",
            },
          },
          s = {
            j = {
              k = "<Esc>",
            },
          },
        },
      })
    end,
  },

  -- Easy motion
  {
    "phaazon/hop.nvim",
    event = "VeryLazy",
    config = function()
      require("hop").setup({
        keys = "etovxqpdygfblzhckisuran",
        jump_on_sole_occurrence = true,
        case_insensitive = true,
        create_hl_autocmd = true,
        uppercase_labels = false,
      })
    end,
  },

  -- Text objects
  {
    "kana/vim-textobj-user",
    event = "VeryLazy",
  },

  {
    "kana/vim-textobj-indent",
    event = "VeryLazy",
  },

  {
    "kana/vim-textobj-syntax",
    event = "VeryLazy",
  },

  {
    "kana/vim-textobj-function",
    event = "VeryLazy",
  },

  {
    "sgur/vim-textobj-parameter",
    event = "VeryLazy",
  },

  -- Exchange
  {
    "tommcdo/vim-exchange",
    event = "VeryLazy",
  },

  -- Replace with register
  {
    "vim-scripts/ReplaceWithRegister",
    event = "VeryLazy",
  },

  -- Splitjoin
  {
    "AndrewRadev/splitjoin.vim",
    event = "VeryLazy",
  },

  -- Move
  {
    "fedepujol/move.nvim",
    event = "VeryLazy",
    config = function()
      require("move").setup({
        line = {
          enable = true,
          indent = true,
        },
        block = {
          enable = true,
          indent = true,
        },
        word = {
          enable = true,
        },
        char = {
          enable = true,
        },
      })
    end,
  },

  -- Treesitter text objects
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    event = "VeryLazy",
    config = function()
      require("nvim-treesitter.configs").setup({
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
              ["av"] = "@variable.outer",
              ["iv"] = "@variable.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]m"] = "@function.outer",
              ["]]"] = "@class.outer",
              ["]a"] = "@parameter.inner",
              ["]v"] = "@variable.outer",
            },
            goto_next_end = {
              ["]M"] = "@function.outer",
              ["]["] = "@class.outer",
              ["]A"] = "@parameter.outer",
              ["]V"] = "@variable.outer",
            },
            goto_previous_start = {
              ["[m"] = "@function.outer",
              ["[["] = "@class.outer",
              ["[a"] = "@parameter.inner",
              ["[v"] = "@variable.outer",
            },
            goto_previous_end = {
              ["[M"] = "@function.outer",
              ["[]"] = "@class.outer",
              ["[A"] = "@parameter.outer",
              ["[V"] = "@variable.outer",
            },
          },
          swap = {
            enable = true,
            swap_next = {
              ["<leader>a"] = "@parameter.inner",
            },
            swap_previous = {
              ["<leader>A"] = "@parameter.inner",
            },
          },
        },
      })
    end,
  },

  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPost",
    config = function()
      require("indent_blankline").setup({
        char = "┊",
        show_trailing_blankline_indent = false,
        show_current_context = true,
        show_current_context_start = true,
        filetype_exclude = {
          "help",
          "packer",
          "NvimTree",
          "Trouble",
          "TelescopePrompt",
          "Float",
          "lspinfo",
          "mason",
          "notify",
          "toggleterm",
          "lazy",
        },
        buftype_exclude = {
          "terminal",
          "nofile",
        },
        context_patterns = {
          "class",
          "return",
          "function",
          "method",
          "^if",
          "^while",
          "^for",
          "^object",
          "^table",
          "block",
          "arguments",
        },
        show_end_of_line = false,
        space_char_blankline = " ",
        context_char = "┊",
        context_highlight_list = {
          "IndentBlanklineIndent1",
          "IndentBlanklineIndent2",
          "IndentBlanklineIndent3",
          "IndentBlanklineIndent4",
          "IndentBlanklineIndent5",
          "IndentBlanklineIndent6",
        },
      })
    end,
  },

  -- Auto save
  {
    "Pocco81/auto-save.nvim",
    event = "VeryLazy",
    config = function()
      require("auto-save").setup({
        enabled = true,
        execution_message = {
          message = function()
            return "AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S")
          end,
          dim = 0.18,
          cleaning_interval = 1250,
        },
        trigger_events = { "InsertLeave", "TextChanged" },
        conditions = {
          exists = true,
          filename_is_not = {},
          filetype_is_not = {},
          modifiable = true,
        },
        write_all_buffers = false,
        on_off_commands = true,
        clean_command_line_interval = 0,
        debounce_delay = 135,
      })
    end,
  },

  -- Undo tree
  {
    "mbbill/undotree",
    event = "VeryLazy",
    config = function()
      vim.g.undotree_WindowLayout = 2
      vim.g.undotree_ShortIndicators = 1
    end,
  },

  -- Persistent undo
  {
    "moll/vim-bbye",
    event = "VeryLazy",
  },

  -- Quickfix
  {
    "stevearc/qf_helper.nvim",
    event = "VeryLazy",
    config = function()
      require("qf_helper").setup({
        prefer_loclist = true,
        sort_lsp = true,
        quickfix = {
          autoclose = true,
          default_bindings = true,
          default_options = true,
          max_height = 10,
          min_height = 1,
          track_location = true,
        },
        loclist = {
          autoclose = true,
          default_bindings = true,
          default_options = true,
          max_height = 10,
          min_height = 1,
          track_location = true,
        },
      })
    end,
  },

  -- Search and replace
  {
    "nvim-pack/nvim-spectre",
    event = "VeryLazy",
    config = function()
      require("spectre").setup({
        color_devicons = true,
        open_cmd = "vsplit",
        live_update = false,
        line_sep_start = "┌-----------------------------------------",
        result_padding = "│  ",
        line_sep = "└-----------------------------------------",
        highlight = {
          ui = "String",
          search = "DiffChange",
          replace = "DiffDelete",
        },
        mapping = {
          ["toggle_line"] = {
            map = "dd",
            cmd = "<cmd>lua require('spectre').toggle_line()<CR>",
            desc = "toggle current line",
          },
          ["enter_file"] = {
            map = "<cr>",
            cmd = "<cmd>lua require('spectre').select_file()<CR>",
            desc = "goto current file",
          },
          ["send_to_qf"] = {
            map = "<leader>q",
            cmd = "<cmd>lua require('spectre').send_to_qf()<CR>",
            desc = "send all item to quickfix",
          },
          ["replace_cmd"] = {
            map = "<leader>c",
            cmd = "<cmd>lua require('spectre').replace_cmd()<CR>",
            desc = "input replace vim command",
          },
          ["show_option_menu"] = {
            map = "<leader>o",
            cmd = "<cmd>lua require('spectre').show_options()<CR>",
            desc = "show option",
          },
          ["run_current_replace"] = {
            map = "<leader>R",
            cmd = "<cmd>lua require('spectre').run_current_replace()<CR>",
            desc = "replace current line",
          },
          ["run_replace"] = {
            map = "<leader>r",
            cmd = "<cmd>lua require('spectre').run_replace()<CR>",
            desc = "replace all",
          },
          ["change_view_mode"] = {
            map = "<leader>v",
            cmd = "<cmd>lua require('spectre').change_view_mode()<CR>",
            desc = "change result view mode",
          },
          ["change_replace_sed"] = {
            map = "tr",
            cmd = "<cmd>lua require('spectre').change_replace_sed()<CR>",
            desc = "use sed in replace",
          },
          ["change_replace_oxi"] = {
            map = "tr",
            cmd = "<cmd>lua require('spectre').change_replace()<CR>",
            desc = "use oxi in replace",
          },
          ["toggle_live_update"] = {
            map = "tu",
            cmd = "<cmd>lua require('spectre').toggle_live_update()<CR>",
            desc = "update change when vim writes file",
          },
          ["resume_last_search"] = {
            map = "<leader>l",
            cmd = "<cmd>lua require('spectre').resume_last_search()<CR>",
            desc = "resume last search before close",
          },
        },
        find_engine = {
          ["rg"] = {
            cmd = "rg",
            args = {
              "--color=never",
              "--no-heading",
              "--with-filename",
              "--line-number",
              "--column",
            },
            options = {
              ["ignore-case"] = {
                value = "--ignore-case",
                icon = "[I]",
                desc = "ignore case",
              },
              ["hidden"] = {
                value = "--hidden",
                desc = "hidden file",
                icon = "[H]",
              },
              ["only_absolute_path"] = {
                value = "--absolute-path",
                desc = "only absolute path",
                icon = "[A]",
              },
              ["no_ignore"] = {
                value = "--no-ignore",
                desc = "no ignore",
                icon = "[N]",
              },
              ["no_ignore_vcs"] = {
                value = "--no-ignore-vcs",
                desc = "no ignore vcs",
                icon = "[V]",
              },
              ["word_regexp"] = {
                value = "--word-regexp",
                desc = "word regexp",
                icon = "[W]",
              },
            },
          },
          ["ag"] = {
            cmd = "ag",
            args = {
              "--vimgrep",
              "--smart-case",
            },
            options = {
              ["ignore-case"] = {
                value = "-i",
                icon = "[I]",
                desc = "ignore case",
              },
              ["hidden"] = {
                value = "--hidden",
                desc = "hidden file",
                icon = "[H]",
              },
              ["only_absolute_path"] = {
                value = "--absolute-path",
                desc = "only absolute path",
                icon = "[A]",
              },
              ["no_ignore"] = {
                value = "--no-ignore",
                desc = "no ignore",
                icon = "[N]",
              },
              ["no_ignore_vcs"] = {
                value = "--no-ignore-vcs",
                desc = "no ignore vcs",
                icon = "[V]",
              },
              ["word_regexp"] = {
                value = "-w",
                desc = "word regexp",
                icon = "[W]",
              },
            },
          },
        },
        replace_engine = {
          ["sed"] = {
            cmd = "sed",
            args = nil,
            options = {
              ["ignore-case"] = {
                value = "--ignore-case",
                icon = "[I]",
                desc = "ignore case",
              },
            },
          },
          ["oxi"] = {
            cmd = "oxi",
            args = {},
            options = {
              ["ignore-case"] = {
                value = "i",
                icon = "[I]",
                desc = "ignore case",
              },
            },
          },
        },
        default = {
          find = {
            cmd = "rg",
            options = { "ignore-case" },
          },
          replace = {
            cmd = "sed",
          },
        },
        replace_vim_cmd = "cdo",
        is_open_target_win = true,
        is_insert_mode = false,
      })
    end,
  },
}