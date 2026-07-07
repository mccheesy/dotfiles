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
	{ src = "https://github.com/bwpge/homekey.nvim" },
	{ src = "https://github.com/mason-org/mason.nvim", version = "v2.3.0" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/nvim-mini/mini.pick", version = "stable" },
	{ src = "https://github.com/rose-pine/neovim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/willyelm/pulse.nvim" },
})

require("homekey").setup()
require("mason").setup()
require("mini.pick").setup()
require("oil").setup()
require("prose").setup()
require("pulse").setup({
	cmdline = false, -- keep native ':' prompt (experimental flag off)
	position = "top",
	border = "rounded",
	navigators = {
		files = {
			git = {
				enable = true -- powers '~' git mode
			}
		}
	}
})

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

--map({ "n", "v", "x" }, "<leader>fg", "<Cmd>Pick grep_live<CR>", { desc = "Live grep" })
--map({ "n", "v", "x" }, "<leader>ff", "<Cmd>Pick files<CR>", { desc = "Files" })
--map({ "n", "v", "x" }, "<leader>fb", "<Cmd>Pick buffers<CR>", { desc = "Buffers" })
map({ "n", "v", "x" }, "<leader>fh", "<Cmd>Pick help<CR>", { desc = "Help" })
map({ "n", "v", "x" }, "<leader>ft", "<Cmd>Pick man<CR>", { desc = "Man pages" })
map({ "n", "v", "x" }, "<C-s>", [[:s/\V]], { desc = "Enter substitute mode in selection" })
map("n", "<leader>q", "<Cmd>copen<CR>", { desc = "View quickfix", silent = true })
map("n", "<leader>p", "<Cmd>Pulse<CR>", { desc = "Command palette" })
map("n", "<leader>e", "<Cmd>Oil<CR>")
map("n", "<leader>wp", "<Cmd>ToggleProseMode<CR>", { desc = "Toggle focused prose mode" })
map("n", "<leader>ww", vim.cmd.update, { desc = "Write the current buffer." })

local function source_vimrc()
	vim.cmd.source(vim.env.MYVIMRC)
end
map("n", "<leader>o", source_vimrc, { desc = "Source " .. vim.fn.expand("$MYVIMRC") })

local function swap_splits()
	local current_buf = vim.fn.bufnr("%")
	local prev_buf = vim.fn.bufnr("#")

	vim.cmd("buffer " .. prev_buf)

	if vim.fn.winnr("$") == 1 then
		vim.cmd("vertical split")
	end

	vim.cmd("wincmd w")
	vim.cmd("buffer " .. current_buf)
	vim.cmd("wincmd w")
end
map("n", "<leader>sw", swap_splits, {
	desc = "Split the current buffer into a vertical split",
	noremap = true,
	silent = true
})

