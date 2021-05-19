if empty(glob('~/.config/nvim/autoload/plug.vim'))
  silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $HOME/.config/vim/vimrc
endif

call plug#begin('~/.config/nvim/plugged')
    Plug 'editorconfig/editorconfig'
    Plug 'itchyny/lightline.vim'
    Plug 'kabouzeid/nvim-lspinstall'
    Plug 'mbbill/undotree'
    Plug 'gruvbox-community/gruvbox'
    Plug 'neovim/nvim-lspconfig'
    Plug 'nvim-lua/popup.nvim'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-telescope/telescope.nvim'
    Plug 'nvim-telescope/telescope-fzy-native.nvim'
    Plug 'nvim-treesitter/nvim-treesitter'
    Plug 'tpope/vim-fugitive'
    Plug 'tpope/vim-sensible'
call plug#end()

source $HOME/.config/vim/vimrc
