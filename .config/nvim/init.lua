if require 'first_load'() then
  return
end

require('packer').startup(function()
  -- Packer can manage itself
  use {
    'rafcamlet/nvim-luapad',
    'wbthomason/packer.nvim',
    'Mofiqul/dracula.nvim',
    {
      'neovim/nvim-lspconfig',
      'williamboman/nvim-lsp-installer'
    },
    { 'nvim-treesitter/nvim-treesitter', run = ':TSUpdate' },
    {
      'nvim-telescope/telescope.nvim',
      requires = {
        { 'nvim-lua/plenary.nvim' },
        { 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' }
      }
    },
    {
      'lewis6991/gitsigns.nvim',
      requires = { 'nvim-lua/plenary.nvim' },
      tag = 'release',
      config = function() require('gitsigns').setup() end
    },
    {
      'kyazdani42/nvim-web-devicons',
      config = function() require('nvim-web-devicons').setup({ default = true }) end
    },
    {
      'famiu/feline.nvim',
      requires = {
        {'kyazdani42/nvim-web-devicons', opt = true},
        {'lewis6991/gitsigns.nvim', opt = true}
      }
    }
  }
end)

require('telescope').load_extension('fzf')

vim.cmd[[colorscheme dracula]]
require('feline_setup')

-- Setup LSP
require('lsp_setup')
require('vim_opts')
require('key_maps')

