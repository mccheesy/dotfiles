local map = vim.keymap.set

map("n", "<leader><space>", "<cmd>nohl<CR>")
-- Move selected line / block of text in visual mode
map("x", "K", "<cmd>move '<-2<CR>gv=gv")
map("x", "J", "<cmd>move '>+1<CR>gv=gv")
-- Remap for dealing with word wrap in Normal mode
map("n", "k", 'v:count == 0 ? "gk" : "k"', { expr = true })
map("n", "j", 'v:count == 0 ? "gj" : "j"', { expr = true })
-- same for visual mode
map("x", "k", '(v:count == 0 && mode() !=# "V") ? "gk" : "k"', { expr = true })
map("x", "j", '(v:count == 0 && mode() !=# "V") ? "gj" : "j"', { expr = true })
