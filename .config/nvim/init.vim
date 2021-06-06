if empty(glob('~/.config/nvim/autoload/plug.vim'))
  silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $HOME/.config/vim/vimrc
endif

call plug#begin('~/.config/nvim/plugged')
    Plug 'editorconfig/editorconfig'
    Plug 'gruvbox-community/gruvbox'
    Plug 'itchyny/lightline.vim'
    Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
    Plug 'kabouzeid/nvim-lspinstall'
    Plug 'leafOfTree/vim-svelte-plugin'
    Plug 'mbbill/undotree'
    Plug 'neovim/nvim-lspconfig'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-lua/popup.nvim'
    Plug 'nvim-telescope/telescope-fzy-native.nvim'
    Plug 'nvim-telescope/telescope.nvim'
    Plug 'nvim-treesitter/nvim-treesitter'
    Plug 'tpope/vim-fugitive'
    Plug 'tpope/vim-sensible'
call plug#end()

lua <<EOF
require'lspconfig'.svelte.setup{}
EOF

source $HOME/.config/vim/vimrc

