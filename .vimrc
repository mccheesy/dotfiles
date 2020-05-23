set mouse=a

" Use tabs instead of buffers
set switchbuf=usetab,newtab

" Enable linters
let g:ale_sign_column_always=1
let g:ale_echo_msg_format='[%linter%] %s [%severity%]'
let g:ale_open_list=1
let g:ale_list_window_size=5
let g:ale_php_phpcs_standard='phpcs.xml.dist'
let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'php': ['phpcbf', 'php_cs_fixer', 'remove_trailing_lines', 'trim_whitespace'],
\}
let g:ale_fix_on_save=1

" use system clipboard
set clipboard=unnamed,unnamedplus

set number
set cursorline
set relativenumber

set wrap
set nolist
set linebreak
set breakat&vim

set scrolloff=5
set sidescrolloff=10

filetype plugin indent on
set autoindent
set tabstop=4
set shiftwidth=4
set expandtab

set wildmenu
set lazyredraw
set showmatch

set incsearch
set hlsearch

set foldenable
set foldlevelstart=3

" Set Theme
set termguicolors
set background=dark
colorscheme snazzy
" let g:lightline = { 'colorscheme': 'snazzy' }
highlight Normal guibg=NONE ctermbg=NONE
highlight Cursorline guibg=NONE ctermbg=NONE
highlight LineNr guibg=NONE ctermbg=NONE
highlight SignColumn guibg=NONE ctermbg=NONE

" Key Mappings
let mapleader=","

let g:netrw_banner=0
let g:netrw_browse_split=4

"Edit some configuration files
nnoremap <leader>iv :vsp ~/.config/nvim/init.vim<CR>
nnoremap <leader>ev :vsp ~/.vimrc<CR>
nnoremap <leader>ez :vsp ~/.zshrc<CR>

" Stop highlighting after searching
nnoremap <leader><space> :nohlsearch<CR>

" Open and close folds
nnoremap <space> za

" Open Gundo.vim (for undo tree traversal)
nnoremap <leader>u :GundoToggle<CR>

autocmd! bufwritepost .vimrc source %
autocmd! bufwritepost init.vim source %
