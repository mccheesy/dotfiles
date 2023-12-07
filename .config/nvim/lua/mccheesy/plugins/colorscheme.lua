return {
  "rose-pine/neovim",
  priority = 1000, -- load first
  config = function()
    vim.cmd('colorscheme rose-pine')
  end,
}
