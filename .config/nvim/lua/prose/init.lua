-- Define a toggle function for prose writing mode
local prose_mode = false
local M = {}

function M.toggle_prose_mode()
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

function M.setup()
	vim.api.nvim_create_user_command(
	  'ToggleProseMode',
	  M.toggle_prose_mode,
	  { desc = 'Toggles prose mode' }
	)
end

return M
