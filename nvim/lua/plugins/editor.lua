return {
  -- ── Fuzzy finder ──────────────────────────────────────────────────────────────
  {
    "nvim-telescope/telescope.nvim",
    cmd          = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond  = function() return vim.fn.executable("make") == 1 end,
      },
    },
    opts = {
      defaults = {
        prompt_prefix    = "  ",
        selection_caret  = " ",
        sorting_strategy = "ascending",
        layout_config    = { prompt_position = "top" },
        mappings = {
          i = {
            ["<C-j>"]   = "move_selection_next",
            ["<C-k>"]   = "move_selection_previous",
            ["<Esc>"]   = "close",
            ["<C-u>"]   = false,
          },
        },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
    end,
  },

  -- ── Keybinding hints ─────────────────────────────────────────────────────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = {
      preset = "modern",
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>l", group = "lsp" },
        { "<leader>r", group = "rust" },
        { "<leader>h", group = "haskell" },
        { "<leader>x", group = "diagnostics" },
        { "<leader>t", group = "terminal" },
        { "<leader>b", group = "buffer" },
      },
    },
  },

  -- ── Auto pairs ────────────────────────────────────────────────────────────────
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts  = { check_ts = true },
  },

  -- ── Surround motions ─────────────────────────────────────────────────────────
  {
    "kylechui/nvim-surround",
    version = "*",
    event   = "VeryLazy",
    opts    = {},
  },

  -- ── Git signs ────────────────────────────────────────────────────────────────
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts  = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
    },
  },

  -- ── Terminal ─────────────────────────────────────────────────────────────────
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd     = "ToggleTerm",
    keys    = { "<leader>tt", "<leader>th", "<leader>tv", "<C-\\>" },
    opts    = {
      open_mapping  = [[<C-\>]],
      shade_terminals = false,
      direction     = "float",
      close_on_exit = true,
      float_opts    = { border = "curved" },
      size = function(term)
        if term.direction == "horizontal" then return 15
        elseif term.direction == "vertical" then return math.floor(vim.o.columns * 0.4)
        end
      end,
    },
  },

  -- ── TODO highlight & search ──────────────────────────────────────────────────
  {
    "folke/todo-comments.nvim",
    event        = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts         = {},
  },
}
