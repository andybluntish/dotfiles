set nocompatible

filetype plugin indent on
syntax on

set autoread
set nowrap
set number
set cursorline
set belloff=all
set laststatus=2
set maxsearchcount=999
set hlsearch incsearch
set mouse=a
set mousemodel=popup_setpos
set sidescroll=1
set nostartofline
set hidden
set switchbuf=uselast
set ttimeout ttimeoutlen=50
set encoding=utf-8
set spelllang=en_au,en_gb
set clipboard+=unnamedplus
set linebreak breakindent showbreak=↪ 
set list listchars=tab:\ \ ,trail:·,extends:>,precedes:<,nbsp:+
set tabstop=2 shiftwidth=0 softtabstop=-1 expandtab smarttab
set autoindent smartindent
set ignorecase smartcase
set formatoptions+=jrn1
set splitbelow splitright
set nojoinspaces
set nolangremap
set completeopt=fuzzy,menuone,noselect,popup
set wildmode=list:longest,list:full
set wildoptions=pum
set wildignore+=.DS_Store,*/.git/*,*/.sass-cache/*,*/node_modules/*
set wildignore+=*/vendor/*,*/log/*,*/tmp/*,*/build/*,*/dist/*,*/doc/*
set wildignore+=*.jpg,*.jpeg,*.gif,*.png,*.gif,*.psd
set grepprg=rg

silent !mkdir -p $HOME/.vim/undo > /dev/null 2>&1
silent !mkdir -p $HOME/.vim/swap > /dev/null 2>&1
silent !mkdir -p $HOME/.vim/backup > /dev/null 2>&1
set undofile
set undolevels=1000
set undodir=~/.vim/undo//
set directory=~/.vim/swap//
set backupdir=~/.vim/backup//
set noshelltemp

set termguicolors
set background=dark
colorscheme slate

" Big button is best
let mapleader=' '

" Speed up viewport scrolling
nnoremap <C-e> 3<C-e>
nnoremap <C-y> 3<C-y>

" Better split switching (Ctrl-j, Ctrl-k, Ctrl-h, Ctrl-l)
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l

" Resize splits with arrow keys
noremap <Left> :vertical resize +1<CR>
noremap <Right> :vertical resize -1<CR>
noremap <Up> :resize +1<CR>
noremap <Down> :resize -1<CR>

" Move based on display lines, not physical lines
noremap j gj
noremap k gk

" Move selected lines up and down
vnoremap <C-j> :m '>+1<CR>gv=gv
vnoremap <C-k> :m '<-2<CR>gv=gv

" Clear Highlight
nnoremap <Esc><Esc> :nohlsearch<CR>

" save without reaching for :
noremap <Leader>w :w<CR>

" Use :w!! to sudo save a file
cnoremap w!! w !sudo tee % >/dev/null

" Commenting
nmap <Leader>/ gcc
vmap <Leader>/ gc

" Toggle buffer diff
nnoremap <Leader>don :diffthis<CR>
nnoremap <Leader>dof :diffoff<CR>

" Copy current file path to clipboard
nnoremap <F10> :let @+ = expand("%")<CR>

" Zoom / Restore splits
function! ToggleZoomWindow() abort
  if exists('t:zoomed') && t:zoomed
    exec t:zoom_winrestcmd
    let t:zoomed = 0
  else
    let t:zoom_winrestcmd = winrestcmd()
    resize
    vertical resize
    let t:zoomed = 1
  endif
endfunction
nnoremap <Leader>z :call ToggleZoomWindow()<CR>

" Filetype associations
autocmd BufNewFile,BufRead *.{webc,njk,ejs} setlocal filetype=html
autocmd BufNewFile,BufRead *.{rjs,rbw,gem,gemspec,ru,rake} setlocal filetype=ruby
autocmd BufNewFile,BufRead {Gemfile,Guardfile,Rakefile,Capfile,Procfile} setlocal filetype=ruby
autocmd BufNewFile,BufRead .{env,envrc} setlocal filetype=sh
autocmd BufNewFile,BufRead *.go.html setlocal filetype=gotmpl

" Filetype-specific settings
autocmd FileType text setlocal wrap linebreak nolist textwidth=0 wrapmargin=0 spell
autocmd FileType plaintex setlocal spell
autocmd FileType markdown setlocal iskeyword-=/ wrap linebreak nolist textwidth=0 wrapmargin=0 spell
autocmd FileType make setlocal noexpandtab
autocmd FileType python setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4
