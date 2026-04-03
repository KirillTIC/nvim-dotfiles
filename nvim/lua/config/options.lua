local opt = vim.opt

-- Line numbers
opt.number         = true
opt.relativenumber = true

-- Indentation (overridden per-filetype)
opt.tabstop     = 4
opt.shiftwidth  = 4
opt.expandtab   = true
opt.smartindent = true
opt.shiftround  = true

-- Search
opt.ignorecase = true
opt.smartcase  = true
opt.hlsearch   = false
opt.incsearch  = true

-- Appearance
opt.termguicolors = true
opt.cursorline    = true
opt.signcolumn    = "yes"
opt.colorcolumn   = "100"
opt.scrolloff     = 8
opt.sidescrolloff = 8
opt.wrap          = false
opt.showmode      = false
opt.laststatus    = 3   -- single global statusline
opt.pumheight     = 12
opt.conceallevel  = 0

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Files
opt.swapfile    = false
opt.backup      = false
opt.undofile    = true
opt.undodir     = vim.fn.stdpath("data") .. "/undodir"
opt.fileencoding = "utf-8"

-- UX
opt.mouse      = "a"
opt.clipboard  = "unnamedplus"
opt.updatetime = 250
opt.timeoutlen = 300
opt.completeopt = "menu,menuone,noselect"

-- Folding via treesitter (nvim 0.10+)
opt.foldmethod = "expr"
opt.foldexpr   = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel  = 99   -- all folds open on start
opt.foldtext   = ""

vim.g.markdown_recommended_style = 0
