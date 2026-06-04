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

vim.g.mapleader = " "
local map = vim.keymap.set

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local opts = { buffer = ev.buf }

		map("n", "gd", vim.lsp.buf.definition, opts)
		map("n", "gD", vim.lsp.buf.declaration, opts)
		map("n", "gi", vim.lsp.buf.implementation, opts)
		map("n", "go", vim.lsp.buf.type_definition, opts)
		map("n", "gr", vim.lsp.buf.references, opts)
		map("n", "gs", vim.lsp.buf.signature_help, opts)
		map("n", "<leader>lr", vim.lsp.buf.rename, opts)
		map("n", "<leader>la", vim.lsp.buf.code_action, opts)
		map({ "n", "v", "x" }, "<leader>lf", vim.lsp.buf.format, opts)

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
	{ src = "https://github.com/mason-org/mason.nvim", version = "v2.3.0" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/bwpge/homekey.nvim" }
})

require("oil").setup()
require("mini.pick").setup()
require("mason").setup()
require("homekey").setup()

vim.cmd("colorscheme rose-pine")
vim.cmd(":hi statusline guibg=NONE")

vim.lsp.enable({
	"basedpyright",
	"bashls",
	"cucumber_language_server",
	"docker_language_server",
	"eslint",
	"gopls",
	"haxe_language_server",
	"jsonls",
	"lua_ls",
	"sqlls",
	"stylelint_lsp",
	"systemd_ls",
	"ts_ls",
	"vimls",
	"yamlls",
	"zk"
})

map("n", "<leader> ", "<Cmd>nohlsearch<CR>", { desc = "Clear highlighting" })

map({ "n", "v", "x" }, "<leader>fg", "<Cmd>Pick grep_live<CR>", { desc = "Live grep" })
map({ "n", "v", "x" }, "<leader>ff", "<Cmd>Pick files<CR>", { desc = "Files" })
map({ "n", "v", "x" }, "<leader>fb", "<Cmd>Pick buffers<CR>", { desc = "Buffers" })
map({ "n", "v", "x" }, "<leader>fh", "<Cmd>Pick help<CR>", { desc = "Help" })
map({ "n", "v", "x" }, "<leader>ft", "<Cmd>Pick man<CR>", { desc = "Man pages" })

map("n", "<C-q>", "<Cmd>copen<CR>", { desc = "View quickfix", silent = true })

map({ "n", "v", "x" }, "<C-s>", [[:s/\V]], { desc = "Enter substitute mode in selection" })

map("n", "<leader>e", "<cmd>Oil<CR>")
map("n", "<leader>ww", vim.cmd.update, { desc = "Write the current buffer." })

local source_vimrc = function() 
	vim.cmd.source(vim.env.MYVIMRC)
end
map("n", "<leader>o", source_vimrc, { desc = "Source " .. vim.fn.expand("$MYVIMRC") })

-- Define a toggle function for prose writing mode
local prose_mode = false

local toggle_prose_mode = function()
  prose_mode = not prose_mode

  if prose_mode then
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
    vim.notify("💻 Prose mode disabled")
  end
end

vim.api.nvim_create_user_command(
  'ToggleProseMode',
  toggle_prose_mode,
  { desc = 'Toggles prose mode' }
)

map("n", "<leader>wp", toggle_prose_mode, { desc = "Toggle focused prose mode" })
