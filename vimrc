syntax on

set mouse=a
set number
set relativenumber
set ruler
set ttimeoutlen=50
set laststatus=2

set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab

set scrolloff=10
set hlsearch

autocmd FileType c,make,go setlocal noexpandtab
tnoremap <Esc> <C-\><C-N>


highlight CursorLineNr ctermfg=Yellow guifg=Yellow
highlight LineNr ctermfg=DarkGray guifg=DarkGray

let mapleader = " "
nnoremap <leader>e :Explore<CR>

" netrw style: tree
let g:netrw_liststyle = 3   " 0=thin 1=long 2=wide 3=tree

" move block of code
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

"keep centered au navigation
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

"keep centered on search
nnoremap n nzzzv
nnoremap N Nzzzv

"indent
vnoremap < <gv
vnoremap > >gv

nnoremap <silent> <leader>h :nohlsearch<CR>

if (has("termguicolors") && !empty(globpath(&runtimepath, "colors/zaibatsu.*")))
    set termguicolors
    set cursorline
    autocmd ColorScheme * for g in ['Normal','NonText','NormalNC','netrwDir','EndOfBuffer','SignColumn'] | exec 'hi' g 'guibg=NONE ctermbg=NONE' | endfor
    colorscheme  zaibatsu
endif

set noswapfile
set nowritebackup
