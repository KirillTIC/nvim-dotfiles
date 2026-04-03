return {
  -- ── Mason: installs LSP servers / formatters ──────────────────────────────────
  {
    "williamboman/mason.nvim",
    cmd   = "Mason",
    build = ":MasonUpdate",
    opts  = {
      ui = {
        border = "rounded",
        icons  = {
          package_installed   = "✓",
          package_pending     = "➜",
          package_uninstalled = "✗",
        },
      },
      ensure_installed = {
        -- LSP servers
        "clangd",
        "rust-analyzer",       -- fallback if not installed via rustup
        -- Formatters / linters
        "stylua",
        "clang-format",
      },
    },
    config = function(_, opts)
      require("mason").setup(opts)
      -- Auto-install ensure_installed list
      local registry = require("mason-registry")
      registry:on("package:install:success", function()
        vim.defer_fn(function()
          -- Notify lspconfig about newly installed servers
          require("lazy.core.handler.event").trigger({
            event = "FileType",
            buf   = vim.api.nvim_get_current_buf(),
          })
        end, 100)
      end)
      registry.refresh(function()
        for _, name in ipairs(opts.ensure_installed) do
          local pkg = registry.get_package(name)
          if not pkg:is_installed() then pkg:install() end
        end
      end)
    end,
  },

  -- ── mason-lspconfig bridge ───────────────────────────────────────────────────
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    opts = {
      -- Disable auto-enable: we manage servers manually via vim.lsp.enable()
      automatic_enable = false,
    },
  },

  -- ── nvim-lspconfig (provides default configs) + shared LSP setup ─────────────
  {
    "neovim/nvim-lspconfig",
    event        = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason.nvim",
      "mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Diagnostic appearance
      vim.diagnostic.config({
        virtual_text  = { prefix = "●", source = "if_many" },
        severity_sort = true,
        float         = { border = "rounded", source = "always" },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.HINT]  = " ",
            [vim.diagnostic.severity.INFO]  = " ",
          },
        },
      })

      -- ── C / C++ via native nvim 0.11 API ───────────────────────────────────
      vim.lsp.config("clangd", {
        capabilities = vim.tbl_deep_extend("force", capabilities, {
          offsetEncoding = { "utf-16" },
        }),
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
          "--header-insertion=iwyu",
          "--suggest-missing-includes",
        },
        on_attach = function(_, bufnr)
          vim.keymap.set("n", "<leader>cs", "<cmd>ClangdSwitchSourceHeader<CR>",
            { buffer = bufnr, desc = "C: Switch header/source" })
        end,
      })
      vim.lsp.enable("clangd")

      -- ── Shared LspAttach keymaps (all languages) ────────────────────────────
      vim.api.nvim_create_autocmd("LspAttach", {
        group    = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = desc })
          end
          local tb = require("telescope.builtin")

          map("gd",         tb.lsp_definitions,     "Go to definition")
          map("gD",         vim.lsp.buf.declaration, "Go to declaration")
          map("gr",         tb.lsp_references,       "References")
          map("gI",         tb.lsp_implementations,  "Go to implementation")
          map("gt",         tb.lsp_type_definitions, "Type definition")
          map("K",          vim.lsp.buf.hover,        "Hover docs")
          map("<C-k>",      vim.lsp.buf.signature_help, "Signature help")
          map("<leader>ca", vim.lsp.buf.code_action,  "Code action")
          map("<leader>rn", vim.lsp.buf.rename,       "Rename symbol")
          map("<leader>lf", function()
            vim.lsp.buf.format({ async = true })
          end, "Format file")
          map("<leader>ds", tb.lsp_document_symbols,  "Document symbols")
          map("<leader>ws", tb.lsp_workspace_symbols, "Workspace symbols")
          map("[d",         vim.diagnostic.goto_prev, "Prev diagnostic")
          map("]d",         vim.diagnostic.goto_next, "Next diagnostic")
          map("<leader>xd", vim.diagnostic.open_float, "Float diagnostic")
        end,
      })
    end,
  },

  -- ── Diagnostics list ─────────────────────────────────────────────────────────
  {
    "folke/trouble.nvim",
    cmd  = "Trouble",
    opts = { use_diagnostic_signs = true },
  },
}
