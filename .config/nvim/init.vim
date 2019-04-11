if empty(glob('~/.config/nvim/autoload/plug.vim'))
  silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source ~/.vimrc
endif

call plug#begin('~/.config/nvim/plugged')
    Plug 'editorconfig/editorconfig'
    Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
    Plug 'junegunn/fzf.vim'
    Plug 'junegunn/goyo.vim'
    Plug 'itchyny/lightline.vim'
    Plug 'junegunn/limelight.vim'
    Plug 'sjl/gundo.vim'
    Plug 'owickstrom/vim-colors-paramount'
    Plug 'tpope/vim-sensible'
    Plug 'w0rp/ale'
call plug#end()

source ~/.vimrc
