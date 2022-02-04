require("core.global")
require("core.options")
require("core.mappings")
require("modules.plugins")

vim.api.nvim_exec([[ autocmd BufNewFile,BufRead *.cls set ft=java ]], false)
vim.api.nvim_exec([[ autocmd BufNewFile,BufRead *.trigger set ft=java ]], false)
