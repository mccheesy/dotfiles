local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

vim.g.mapleader = ' '
map('n', '<leader> ', ':nohlsearch<CR>', opts)
map('n', '<leader>ev', ':vsp ~/.config/nvim/init.lua<CR>', opts) 
map('n', '<leader>ez', ':vsp ~/.config/zsh/.zshrc<CR>', opts)
map('n', '<leader>ek', ':vsp ~/.config/kitty/kitty.conf<CR>', opts)

-- close the current buffer
map('n', '<leader>bd', '<CMD>:bd', opts)

-- easier window switching
map('n', '<C-h>', '<C-w>h', opts)
map('n', '<C-j>', '<C-w>j', opts)
map('n', '<C-k>', '<C-w>k', opts)
map('n', '<C-l>', '<C-w>l', opts)

-- make Y behave
map('n', 'Y', 'yy', opts)

-- Reselect visual selection after indenting
map('v', '<', '<gv', opts)
map('v', '>', '>gv', opts)

-- Maintain the cursor position when yanking a visual selection
-- http://ddrscott.github.io/blog/2016/yank-without-jank/
map('v', 'y', 'myy`y', opts)
map('v', 'Y', 'myY`y', opts)

-- Handy shortcuts for Telescope
local function map_tele(key, f)
  local rhs = string.format("<CMD>lua require('telescope.builtin').%s()<CR>", f)
  vim.api.nvim_set_keymap('n', key, rhs, opts)
end
map_tele('<leader>fF', 'find_files')
map_tele('<leader>ff', 'git_files')
map_tele('<leader>fe', 'file_browser')
map_tele('<leader>fg', 'live_grep')
map_tele('<leader>fb', 'buffers')
map_tele('<leader>fh', 'help_tags')
map_tele('<leader>fp', 'oldfiles')
map_tele('<leader>fq', 'quickfix')
map_tele('<leader>f.', 'grep_string')

-- Telescope LSP shortcuts
map_tele('<leader>fo', 'lsp_document_symbols')
map_tele('<leader>fO', 'lsp_workspace_symbols')
map_tele('<leader>fx', 'lsp_code_actions')
map_tele('<leader>fX', 'lsp_range_code_actions')
map_tele('<leader>fk', 'lsp_definitions')
map_tele('<leader>fK', 'lsp_references')

-- When text is wrapped, move by terminal rows, not lines, unless a count is provided
opts['expr'] = true
map('n', 'j', "v:count ? 'j' : 'gj'", opts)
map('n', 'k', "v:count ? 'k' : 'gk'", opts)

