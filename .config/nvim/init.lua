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
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/bwpge/homekey.nvim" },
	{ src = "https://github.com/mason-org/mason.nvim", version = "v2.3.0" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/nvim-mini/mini.pick", version = "stable" },
	{ src = "https://github.com/rose-pine/neovim" },
	{ src = "https://github.com/sindrets/diffview.nvim" },
	{ src = "https://github.com/NeogitOrg/neogit" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/willyelm/pulse.nvim" },
	{ src = "https://github.com/folke/trouble.nvim" },
})

require("homekey").setup()
require("mason").setup()
require("mini.pick").setup()
require("oil").setup()
require("prose").setup()
require("pulse").setup({
	cmdline = false,
	position = "top",
	border = "rounded",
	navigators = {
		files = {
			git = {
				enable = true
			}
		}
	}
})
require("trouble").setup({})
require("vimforce").setup()

vim.cmd("colorscheme rose-pine")
vim.cmd(":hi statusline guibg=NONE")

require("nvim-treesitter.configs").setup({
	ensure_installed = {
		"apex",
		"css",
		"html",
		"javascript",
		"json",
		"lua",
		"markdown",
		"markdown_inline",
		"python",
		"typescript",
		"xml"
	},
	highlight = { enable = true }
})

vim.lsp.enable({
	"apex_ls",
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

map("n", "<leader> ", ":nohl<cr>", { desc = "Clear highlighting" })
map({ "n", "v", "x" }, "<C-s>", [[:s/\V]], { desc = "Enter substitute mode in selection" })
map({ "n" }, "<leader>q", ":copen<cr>", { desc = "View quickfix", silent = true })
map({ "n" }, "<leader>p", "<cmd>Pulse<cr>")
map({ "n" }, "<leader>e", "<cmd>Oil<cr>")
map({ "n" }, "<leader>wp", "<cmd>ToggleProseMode<cr>", { desc = "Toggle focused prose mode" })
map({ "n" }, "<leader>ww", "<cmd>update<cr>", { desc = "Write the current buffer." })

-- picker keybinds
map({ "n", "v", "x" }, "<leader>fg", "<cmd>Pick grep_live<cr>", { desc = "Live grep" })
map({ "n", "v", "x" }, "<leader>ff", "<cmd>Pick files<cr>", { desc = "Files" })
map({ "n", "v", "x" }, "<leader>fb", "<cmd>Pick buffers<cr>", { desc = "Buffers" })
map({ "n", "v", "x" }, "<leader>fh", "<cmd>Pick help<cr>", { desc = "Help" })
map({ "n", "v", "x" }, "<leader>ft", "<cmd>Pick man<cr>", { desc = "Help" })

-- trouble.nvim keybinds
map({ "n" }, "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
map({ "n" }, "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer Diagnostics (Trouble)" })
map({ "n" }, "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
map({ "n" }, "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", { desc = "LSP Definitions / references / ... (Trouble)" })
map({ "n" }, "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
map({ "n" }, "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

local neogit = require("neogit")
map({ "n" }, "<leader>gf", function() neogit.open({ kind = "floating" }) end, { desc = "Open Neogit UI (Floating)" })
map({ "n" }, "<leader>gg", function() neogit.open({ kind = "replace" }) end, { desc = "Open Neogit UI (Replace)" })
map({ "n" }, "<leader>gs", function() neogit.open({ kind = "vsplit" }) end, { desc = "Open Neogit UI (Split)" })
map({ "n" }, "<leader>gc", function() neogit.open({ "commit" }) end, { desc = "Open Neogit (Commit)" })

local function source_vimrc()
	vim.cmd.source(vim.env.MYVIMRC)
end
map({ "n", "v", "x" }, "<leader>o", source_vimrc, { desc = "Source " .. vim.fn.expand("$MYVIMRC") })

