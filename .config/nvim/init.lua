vim.cmd([[set mouse=nvi]])
vim.cmd([[set noswapfile]])
vim.o.winborder = "rounded"
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.showtabline = 4
vim.o.signcolumn = "yes"
vim.o.wrap = false
vim.o.cursorcolumn = false
vim.o.ignorecase = true
vim.o.smartindent = true
vim.o.termguicolors = true
vim.o.undofile = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.showtabline = 0
vim.o.clipboard = "unnamedplus"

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
	{ src = "https://github.com/mason-org/mason.nvim" }
})

vim.cmd(":hi statusline guibg=NONE")
vim.cmd("colorscheme rose-pine")

require("oil").setup()
require("mini.pick").setup()
require("mason").setup()
require("nvim-treesitter.configs").setup({
	ensure_installed = { "lua", "python" },
	highlight = { enable = true }
})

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
map({ "n" }, "<leader>w", "<Cmd>update<CR>", { desc = "Write the current buffer." })
-- map({ "n" }, "<M-n>", "<cmd>resize +2<CR>")
-- map({ "n" }, "<M-e>", "<cmd>resize -2<CR>")
-- map({ "n" }, "<M-i>", "<cmd>vertical resize +5<CR>")
-- map({ "n" }, "<M-m>", "<cmd>vertical resize -5<CR>")
