return {
  -- ── Colorscheme ─────────────────────────────────────────────────────────────
  {
    "sainnhe/gruvbox-material",
    priority = 1000,
    config = function()
      vim.g.gruvbox_material_background          = "medium"  -- "hard" | "medium" | "soft"
      vim.g.gruvbox_material_foreground          = "material" -- "material" | "mix" | "original"
      vim.g.gruvbox_material_enable_italic       = true
      vim.g.gruvbox_material_enable_bold         = true
      vim.g.gruvbox_material_better_performance  = true
      vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
      vim.g.gruvbox_material_sign_column_background = "none"
      vim.cmd.colorscheme("gruvbox-material")
    end,
  },

  -- ── Statusline ───────────────────────────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    event        = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme              = "gruvbox-material",
        globalstatus       = true,
        component_separators = "|",
        section_separators   = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ── Buffer tabs ──────────────────────────────────────────────────────────────
  {
    "akinsho/bufferline.nvim",
    event        = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode               = "buffers",
        separator_style    = "slant",
        diagnostics        = "nvim_lsp",
        always_show_bufferline = false,
        offsets = {
          {
            filetype  = "neo-tree",
            text      = "File Explorer",
            highlight = "Directory",
            separator = true,
          },
        },
      },
    },
  },

  -- ── File explorer ────────────────────────────────────────────────────────────
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch       = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    cmd  = "Neotree",
    opts = {
      window = { position = "left", width = 35 },
      filesystem = {
        filtered_items = {
          visible       = false,
          hide_dotfiles = false,
          hide_gitignored = true,
        },
        follow_current_file = { enabled = true },
      },
    },
  },

  -- ── Indent guides ────────────────────────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    main  = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts  = {
      indent = { char = "│" },
      scope  = { enabled = true },
    },
  },

  -- ── UI overhaul (cmdline, messages, notifications) ───────────────────────────
  {
    "folke/noice.nvim",
    event        = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"]                = true,
          ["cmp.entry.get_documentation"]                  = true,
        },
      },
      presets = {
        bottom_search        = true,
        command_palette      = true,
        long_message_to_split = true,
        lsp_doc_border       = true,
      },
    },
  },

  -- ── LSP progress spinner ────────────────────────────────────────────────────
  {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts  = { notification = { window = { winblend = 0 } } },
  },

  -- ── Dashboard ────────────────────────────────────────────────────────────────
  {
    "goolord/alpha-nvim",
    event        = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
        "                                                   ",
        " ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
        " ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
        " ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
        " ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        " ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
        " ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
        "                                                   ",
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find file",    "<cmd>Telescope find_files<CR>"),
        dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<CR>"),
        dashboard.button("g", "  Live grep",    "<cmd>Telescope live_grep<CR>"),
        dashboard.button("e", "  New file",     "<cmd>enew<CR>"),
        dashboard.button("l", "󰒲  Lazy",         "<cmd>Lazy<CR>"),
        dashboard.button("q", "  Quit",         "<cmd>qa<CR>"),
      }

      require("alpha").setup(dashboard.config)
    end,
  },

  -- ── Rainbow brackets (особенно полезно для Haskell) ──────────────────────────
  {
    "HiPhish/rainbow-delimiters.nvim",
    event        = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      local rainbow = require("rainbow-delimiters")
      vim.g.rainbow_delimiters = {
        strategy = {
          [""]       = rainbow.strategy["global"],
          vim        = rainbow.strategy["local"],
        },
        query = {
          [""]       = "rainbow-delimiters",
          lua        = "rainbow-blocks",
          haskell    = "rainbow-delimiters",
        },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },
}
