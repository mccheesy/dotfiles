vim.cmd([[set mouse=nvi]])
vim.cmd([[set noswapfile]])
vim.opt.wrap = false
vim.opt.linebreak = false
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "80"
vim.opt.spell = false
vim.opt.conceallevel = 0
vim.opt.showmode = true
vim.opt.showcmd = true
vim.opt.laststatus = 2
vim.opt.scrolloff = 5

vim.opt.winborder = "rounded"
vim.opt.showtabline = 0

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.ignorecase = true
vim.opt.smartindent = true

vim.opt.termguicolors = true
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local opts = { buffer = ev.buf }

		vim.keymap.set("n", "gd", "<Cmd>lua vim.lsp.buf.definition()<CR>", opts)
		vim.keymap.set("n", "gD", "<Cmd>lua vim.lsp.buf.declaration()<CR>", opts)
		vim.keymap.set("n", "gi", "<Cmd>lua vim.lsp.buf.implementation<CR>", opts)
		vim.keymap.set("n", "go", "<Cmd>lua vim.lsp.buf.type_definition<CR>", opts)
		vim.keymap.set("n", "gr", "<Cmd>lua vim.lsp.buf.references<CR>", opts)
		vim.keymap.set("n", "gs", "<Cmd>lua vim.lsp.buf.signature_help<CR>", opts)
		vim.keymap.set('n', '<leader>lr', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
		vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, opts)
		vim.keymap.set({ "n", "v", "x" }, "<leader>lf", vim.lsp.buf.format, opts)

		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client ~= nil and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})
vim.opt.completeopt = { "menuone", "noselect", "popup" }

vim.pack.add({
	{ src = "https://github.com/rose-pine/neovim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-mini/mini.pick", version = "stable" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/bwpge/homekey.nvim" }
})

vim.cmd(":hi statusline guibg=NONE")
vim.cmd("colorscheme rose-pine")

require("oil").setup()
require("mini.pick").setup()
require("nvim-treesitter.configs").setup({
	ensure_installed = { "lua", "python", "markdown", "markdown_inline" },
	highlight = { enable = true }
})
require("mason").setup()
require("homekey").setup()

vim.cmd(":hi statusline guibg=NONE")
vim.cmd("colorscheme rose-pine")

vim.lsp.enable({ "lua_ls" })

vim.g.mapleader = " "

local map = vim.keymap.set
map("n", "<leader> ", ":nohl<CR>", { desc = "Clear highlighting" })
map({ "n", "v", "x" }, "<leader>z", "<Cmd>e ~/.config/zsh<CR>", { desc = "Edit zsh config" })
map({ "n", "v", "x" }, "<leader>n", "<Cmd>e ~/.config/nvim<CR>", { desc = "Edit nvim config" })
map({ "n", "v", "x" }, "<leader>o", "<Cmd>source $MYVIMRC<CR>", { desc = "Source " .. vim.fn.expand("$MYVIMRC") })
map({ "n", "v", "x" }, "<leader>O", "<Cmd>restart<CR>", { desc = "Restart vim." })
map({ "n", "v", "x" }, "<C-s>", [[:s/\V]], { desc = "Enter substitue mode in selection" })
map({ "n", "v", "x" }, "<leader>fg", ":Pick grep_live<CR>", { desc = "Live grep" })
map({ "n", "v", "x" }, "<leader>ff", ":Pick files<CR>", { desc = "Files" })
map({ "n", "v", "x" }, "<leader>fb", ":Pick buffers<CR>", { desc = "Buffers" })
map({ "n", "v", "x" }, "<leader>fh", ":Pick help<CR>", { desc = "Help" })
map({ "n", "v", "x" }, "<leader>ft", ":Pick man<CR>", { desc = "Help" })
map({ "n" }, "<leader>e", "<cmd>Oil<CR>")
map({ "n" }, "<C-q>", ":copen<CR>", { desc = "View quickfix", silent = true })
map({ "n" }, "<leader>ww", "<Cmd>update<CR>", { desc = "Write the current buffer." })
-- map({ "n" }, "<M-n>", "<cmd>resize +2<CR>")
-- map({ "n" }, "<M-e>", "<cmd>resize -2<CR>")
-- map({ "n" }, "<M-i>", "<cmd>vertical resize +5<CR>")
-- map({ "n" }, "<M-m>", "<cmd>vertical resize -5<CR>")

-- Define a toggle function for prose writing mode
local prose_mode = false

function ToggleProseMode()
  prose_mode = not prose_mode

  if prose_mode then
    -- Enable prose-friendly settings
    vim.opt.wrap = true
    vim.opt.linebreak = true
    vim.opt.number = false
    vim.opt.relativenumber = false
    vim.opt.cursorline = false
	vim.opt.signcolumn = "no"
    vim.opt.colorcolumn = ""
    vim.opt.spell = true
    vim.opt.conceallevel = 2
    vim.opt.showmode = false
    vim.opt.showcmd = false
    vim.opt.laststatus = 0
    vim.opt.scrolloff = 999 -- center cursor
    vim.notify("📝 Prose mode enabled")
  else
    -- Restore your usual code editing defaults
    vim.opt.wrap = false
    vim.opt.linebreak = false
    vim.opt.number = true
    vim.opt.relativenumber = true
    vim.opt.cursorline = true
    vim.opt.colorcolumn = "80"
    vim.opt.spell = false
    vim.opt.conceallevel = 0
    vim.opt.showmode = true
    vim.opt.showcmd = true
    vim.opt.laststatus = 2
    vim.opt.scrolloff = 5
    vim.notify("💻 Prose mode disabled")
  end
end

vim.api.nvim_create_user_command(
  'ToggleProseMode',
  ToggleProseMode,
  {
    desc = 'Toggles prose mode' -- Optional, but good practice
  }
)

-- Keybinding to toggle prose mode
vim.keymap.set("n", "<leader>wp", ToggleProseMode, { desc = "Toggle focused prose mode" })
