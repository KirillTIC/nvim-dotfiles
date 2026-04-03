-- nvim-treesitter was refactored in late 2024:
--  • `nvim-treesitter.configs` module is gone
--  • highlight/indent now use nvim's native vim.treesitter
--  • textobjects use new module `nvim-treesitter-textobjects`

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build        = ":TSUpdate",
    event        = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    config = function()
      -- Install parsers
      require("nvim-treesitter").setup({
        ensure_installed = {
          "bash", "c", "diff", "haskell", "lua", "luadoc",
          "markdown", "markdown_inline", "query",
          "rust", "toml", "vim", "vimdoc",
          "yaml", "json", "gitcommit",
        },
      })

      -- Enable highlight + treesitter indent for every buffer that has a parser
      local function enable_ts(bufnr)
        local ok = pcall(vim.treesitter.start, bufnr)
        if ok then
          vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      enable_ts(vim.api.nvim_get_current_buf())
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev) enable_ts(ev.buf) end,
      })

      -- ── Textobjects ────────────────────────────────────────────────────────
      local tobj   = require("nvim-treesitter-textobjects")
      local select = require("nvim-treesitter-textobjects.select")
      local move   = require("nvim-treesitter-textobjects.move")
      local swap   = require("nvim-treesitter-textobjects.swap")

      tobj.setup({ select = { lookahead = true }, move = { set_jumps = true } })

      -- Select text objects  (visual + operator-pending)
      local sel_map = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
        ["aa"] = "@parameter.outer",
        ["ia"] = "@parameter.inner",
        ["ab"] = "@block.outer",
        ["ib"] = "@block.inner",
      }
      for key, query in pairs(sel_map) do
        vim.keymap.set({ "x", "o" }, key, function()
          select.select_textobject(query, "textobjects")
        end, { desc = "TS: " .. query })
      end

      -- Move between text objects
      local move_map = {
        { key = "]f", fn = move.goto_next_start,     q = "@function.outer", desc = "Next function" },
        { key = "[f", fn = move.goto_previous_start,  q = "@function.outer", desc = "Prev function" },
        { key = "]c", fn = move.goto_next_start,     q = "@class.outer",    desc = "Next class" },
        { key = "[c", fn = move.goto_previous_start,  q = "@class.outer",    desc = "Prev class" },
        { key = "]a", fn = move.goto_next_start,     q = "@parameter.inner", desc = "Next param" },
        { key = "[a", fn = move.goto_previous_start,  q = "@parameter.inner", desc = "Prev param" },
      }
      for _, m in ipairs(move_map) do
        vim.keymap.set("n", m.key, function()
          m.fn(m.q, "textobjects")
        end, { desc = "TS: " .. m.desc })
      end

      -- Swap parameters
      vim.keymap.set("n", "<leader>sa", function()
        swap.swap_next("@parameter.inner", "textobjects")
      end, { desc = "TS: Swap next param" })
      vim.keymap.set("n", "<leader>sA", function()
        swap.swap_previous("@parameter.inner", "textobjects")
      end, { desc = "TS: Swap prev param" })
    end,
  },
}
