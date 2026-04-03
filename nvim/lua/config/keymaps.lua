local map = vim.keymap.set

vim.g.mapleader      = " "
vim.g.maplocalleader = " "

-- ── General ──────────────────────────────────────────────────────────────────
map("n", "<Esc>",   "<cmd>nohlsearch<CR>")
map("n", "<C-s>",   "<cmd>w<CR>",           { desc = "Save" })
map("i", "<C-s>",   "<Esc><cmd>w<CR>",      { desc = "Save" })
map("n", "<leader>q", "<cmd>q<CR>",         { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa!<CR>",       { desc = "Quit all" })

-- ── Windows ───────────────────────────────────────────────────────────────────
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-Up>",    "<cmd>resize +2<CR>")
map("n", "<C-Down>",  "<cmd>resize -2<CR>")
map("n", "<C-Left>",  "<cmd>vertical resize -2<CR>")
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>")

-- ── Buffers ───────────────────────────────────────────────────────────────────
map("n", "<S-h>",     "<cmd>bprevious<CR>",  { desc = "Prev buffer" })
map("n", "<S-l>",     "<cmd>bnext<CR>",      { desc = "Next buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>",   { desc = "Delete buffer" })
map("n", "<leader>bD", "<cmd>bdelete!<CR>",  { desc = "Force delete buffer" })

-- ── Editing ───────────────────────────────────────────────────────────────────
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move lines down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move lines up" })
-- Paste over selection without yanking
map("x", "<leader>p", '"_dP', { desc = "Paste (no yank)" })
-- Keep cursor centred when scrolling / searching
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- ── File Explorer ─────────────────────────────────────────────────────────────
map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle explorer" })

-- ── Telescope / Find ─────────────────────────────────────────────────────────
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>",  { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",   { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>",     { desc = "Buffers" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>",    { desc = "Recent files" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>",   { desc = "Help" })
map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>",     { desc = "Keymaps" })
map("n", "<leader>ft", "<cmd>TodoTelescope<CR>",         { desc = "TODO comments" })

-- ── Diagnostics / Trouble ────────────────────────────────────────────────────
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>",               { desc = "Diagnostics" })
map("n", "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>",  { desc = "Buffer diagnostics" })
map("n", "<leader>xs", "<cmd>Trouble symbols toggle<CR>",                   { desc = "Symbols" })
map("n", "<leader>xl", "<cmd>Trouble lsp toggle<CR>",                       { desc = "LSP" })

-- ── Terminal ──────────────────────────────────────────────────────────────────
map("n", "<leader>tt", "<cmd>ToggleTerm<CR>",                              { desc = "Float terminal" })
map("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>",         { desc = "Horizontal terminal" })
map("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical size=60<CR>",   { desc = "Vertical terminal" })
map("t", "<Esc><Esc>", "<C-\\><C-n>",                                      { desc = "Exit terminal mode" })

-- ── Git ───────────────────────────────────────────────────────────────────────
map("n", "]g", "<cmd>Gitsigns next_hunk<CR>", { desc = "Next hunk" })
map("n", "[g", "<cmd>Gitsigns prev_hunk<CR>", { desc = "Prev hunk" })
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>",  { desc = "Preview hunk" })
map("n", "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>",    { desc = "Stage hunk" })
map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>",    { desc = "Reset hunk" })
map("n", "<leader>gb", "<cmd>Gitsigns blame_line<CR>",    { desc = "Blame line" })
