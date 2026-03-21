local map = vim.keymap.set

-- Move selected lines up/down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor centered when jumping
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Paste without losing register
map("x", "<leader>p", [["_dP]])

-- Copy to system clipboard
map({"n", "v"}, "<leader>y", [["+y]])
map("n", "<leader>Y", [["+Y]])

-- Delete to void register
map({"n", "v"}, "<leader>d", [["_d]])

-- Quick escape from insert mode
map("i", "jk", "<Esc>")

-- File explorer
map("n", "<leader>pv", vim.cmd.Ex)

-- Format buffer
map("n", "<leader>f", function() vim.lsp.buf.format() end)
