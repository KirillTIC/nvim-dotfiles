-- Language-specific plugins for Rust, Haskell, C
-- NOTE: rust-analyzer should ideally be installed via `rustup component add rust-analyzer`
-- NOTE: haskell-language-server should be installed via `ghcup install hls`
--       (Mason can also install it but GHCup ensures correct GHC version match)

-- Haskell semantic token highlight overrides.
-- HLS отправляет @lsp.type.* токены — прописываем их явно чтобы получить
-- максимум цветов: типы, конструкторы, классы, модули, переменные — все разные.
vim.api.nvim_create_autocmd("LspAttach", {
  pattern  = { "*.hs", "*.lhs" },
  group    = vim.api.nvim_create_augroup("HaskellSemanticHL", { clear = true }),
  callback = function()
    local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end
    -- Types (включая type aliases и newtypes)
    hl("@lsp.type.type.haskell",          { link = "Type" })
    hl("@lsp.type.class.haskell",         { link = "Structure" })
    -- Конструкторы данных — отличаются от функций
    hl("@lsp.type.enumMember.haskell",    { link = "Constant" })
    -- Переменные типов (a, b, f, m, ...)
    hl("@lsp.type.typeParameter.haskell", { link = "Identifier", italic = true })
    -- Функции верхнего уровня
    hl("@lsp.type.function.haskell",      { link = "Function" })
    -- Операторы (>>=, <$>, ., $, ...)
    hl("@lsp.type.operator.haskell",      { link = "Operator" })
    -- Модули (Data.List, Control.Monad, ...)
    hl("@lsp.type.module.haskell",        { link = "Include" })
    -- Поля записей
    hl("@lsp.type.property.haskell",      { link = "Field" })
    -- Ключевые слова (where, let, in, do, ...)
    hl("@lsp.type.keyword.haskell",       { link = "Keyword" })
    -- Macro/Template Haskell splices
    hl("@lsp.type.macro.haskell",         { link = "Macro" })
    -- Модификаторы: делаем declaration-сайты жирными
    hl("@lsp.typemod.function.declaration.haskell", { bold = true, link = "Function" })
    hl("@lsp.typemod.type.declaration.haskell",     { bold = true, link = "Type" })
  end,
})

local function get_capabilities()
  local caps = vim.lsp.protocol.make_client_capabilities()
  local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
  if ok then caps = cmp_lsp.default_capabilities(caps) end
  return caps
end

return {
  -- ── Rust ─────────────────────────────────────────────────────────────────────
  -- Full rust-analyzer integration: runnables, debuggables, macro expansion, etc.
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    ft      = { "rust" },
    init = function()
      vim.g.rustaceanvim = {
        tools = {
          hover_actions = { auto_focus = true },
        },
        server = {
          capabilities = get_capabilities(),
          settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures          = true,
                loadOutDirsFromCheck = true,
                buildScripts         = { enable = true },
              },
              checkOnSave = {
                allFeatures = true,
                command     = "clippy",
                extraArgs   = { "--no-deps" },
              },
              procMacro = {
                enable = true,
                ignored = {
                  ["async-trait"]     = { "async_trait" },
                  ["async-recursion"] = { "async_recursion" },
                },
              },
              inlayHints = {
                chainingHints          = { enable = true },
                parameterHints         = { enable = true },
                typeHints              = { enable = true },
                closingBraceHints      = { enable = true, minLines = 20 },
                closureReturnTypeHints = { enable = "never" },
                lifetimeElisionHints   = { enable = "skip_trivial" },
                maxLength              = 30,
              },
            },
          },
          on_attach = function(_, bufnr)
            local map = function(keys, func, desc)
              vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "Rust: " .. desc })
            end
            -- rustaceanvim-specific commands (supersede generic LSP ones)
            map("K",          "<cmd>RustLsp hover actions<CR>",  "Hover actions")
            map("<leader>rr", "<cmd>RustLsp runnables<CR>",      "Runnables")
            map("<leader>rt", "<cmd>RustLsp testables<CR>",      "Testables")
            map("<leader>rd", "<cmd>RustLsp debuggables<CR>",    "Debuggables")
            map("<leader>re", "<cmd>RustLsp expandMacro<CR>",    "Expand macro")
            map("<leader>rc", "<cmd>RustLsp openCargo<CR>",      "Open Cargo.toml")
            map("<leader>rp", "<cmd>RustLsp parentModule<CR>",   "Parent module")
            map("<leader>rj", "<cmd>RustLsp joinLines<CR>",      "Join lines")
            map("<leader>rx", "<cmd>RustLsp explainError<CR>",   "Explain error")
            map("<leader>rm", "<cmd>RustLsp rebuildProcMacros<CR>", "Rebuild proc macros")
          end,
        },
      }
    end,
  },

  -- ── Haskell ───────────────────────────────────────────────────────────────────
  -- HLS integration + GHCi REPL + Hoogle search
  {
    "mrcjkb/haskell-tools.nvim",
    version      = "^4",
    ft           = { "haskell", "lhaskell", "cabal" },
    dependencies = { "nvim-lua/plenary.nvim" },
    init = function()
      vim.g.haskell_tools = {
        tools = {
          hover = {
            stylize_markdown = true,
          },
          repl = {
            handler    = "toggleterm",  -- uses your ToggleTerm setup
            auto_focus = true,
          },
          definition = {
            hoogle_signature_fallback = true,
          },
        },
        hls = {
          capabilities = get_capabilities(),
          settings = {
            haskell = {
              checkProject       = true,
              formattingProvider = "ormolu",
              plugin = {
                hlint      = { globalOn = true },
                eval       = { globalOn = true },
                rename     = { globalOn = true },
                moduleName = { globalOn = true },
              },
            },
          },
          on_attach = function(_, bufnr)
            local ht  = require("haskell-tools")
            local map = function(keys, func, desc)
              vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "Haskell: " .. desc })
            end
            map("<leader>hr", ht.repl.toggle,  "Toggle GHCi REPL")
            map("<leader>hf", function()
              ht.repl.toggle(vim.api.nvim_buf_get_name(bufnr))
            end, "REPL for current file")
            map("<leader>hq", ht.repl.quit,                    "Quit REPL")
            map("<leader>hh", ht.hoogle.hoogle_signature,      "Hoogle signature")
            map("<leader>he", "<cmd>HlsEvalAll<CR>",           "Evaluate all")
            map("<leader>ht", "<cmd>HlsTypedHoles<CR>",        "Typed holes")
          end,
        },
      }
    end,
  },

  -- ── TOML (Cargo.toml helper) ──────────────────────────────────────────────────
  {
    "saecki/crates.nvim",
    tag   = "stable",
    event = { "BufRead Cargo.toml" },
    opts  = {
      completion = {
        cmp = { enabled = true },
      },
      lsp = {
        enabled             = true,
        actions             = true,
        hover               = true,
        completion          = true,
      },
    },
    config = function(_, opts)
      require("crates").setup(opts)
      -- Cargo.toml keymaps
      vim.api.nvim_create_autocmd("BufRead", {
        pattern  = "Cargo.toml",
        callback = function(ev)
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = "Crates: " .. desc })
          end
          local crates = require("crates")
          map("<leader>ct", crates.toggle,             "Toggle")
          map("<leader>cr", crates.reload,             "Reload")
          map("<leader>cv", crates.show_versions_popup, "Versions")
          map("<leader>cf", crates.show_features_popup, "Features")
          map("<leader>cu", crates.update_crate,       "Update crate")
          map("<leader>cU", crates.update_all_crates,  "Update all")
          map("<leader>cg", crates.upgrade_crate,      "Upgrade crate")
          map("<leader>cG", crates.upgrade_all_crates, "Upgrade all")
        end,
      })
    end,
  },
}
