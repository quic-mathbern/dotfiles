set enc=utf-8
filetype plugin indent on
set autoindent
set smartindent
syntax on
set title
set tabstop=8
set softtabstop=8
set shiftwidth=8
set noexpandtab
set cc=80
set number
set wrap
set mouse=a
set showmatch
set laststatus=2
set ruler
set cursorline
set background=dark
set hidden
set wildmenu
set showcmd
set hlsearch
set nostartofline
set showmode
set clipboard=unnamed,unnamedplus
autocmd VimLeave * call system("xsel -ib", getreg('+'))
set autoread
"set titlestring=vim:%(\ [%M]%)\ %t%(\ (%{fnamemodify(substitute(getcwd(),\ $HOME,\ '~',\ ''),\ ':t')})%)%(\ %a%)
set titlestring=vim:%(\ [%M]%)\ %t%(\ %a%)
set title

autocmd FileType tex setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab
autocmd FileType lua setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab

"colorscheme evening
"highlight Normal ctermbg=Black
hi Visual ctermfg=0 guifg=#eeeeee ctermbg=180  guibg=#875f87

call plug#begin('~/.vim/plugged')
"Plug 'airblade/vim-gitgutter' "slower than vim-signify
Plug 'mhinz/vim-signify'
Plug 'tpope/vim-surround'
Plug 'vim-airline/vim-airline'
Plug 'justinmk/vim-syntax-extra'
Plug 'lervag/vimtex'
Plug 'editorconfig/editorconfig-vim'
Plug 'haya14busa/vim-poweryank'
call plug#end()

augroup ssh_clipboard
  au!
  au TextYankPost * call poweryank#opfunc_osc52(visualmode())
augroup END

" vim-signify settings
let g:signify_sign_change = '~'
highlight SignColumn ctermbg=NONE cterm=NONE guibg=NONE gui=NONE
highlight SignifySignAdd    ctermfg=46  cterm=bold ctermbg=22
highlight SignifySignDelete ctermfg=white cterm=bold ctermbg=124
highlight SignifySignChange ctermfg=228 cterm=bold ctermbg=130
set updatetime=750 "I think this is not exclusively to vim-signify

let &t_SI = "\<Esc>]50;CursorShape=1\x7"
let &t_SR = "\<Esc>]50;CursorShape=2\x7"
let &t_EI = "\<Esc>]50;CursorShape=0\x7"

map <C-\> :NERDTreeToggle<CR>
"map <C-t> :tabnew<CR>

function! s:DiffWithSaved()
  let filetype=&ft
  diffthis
  vnew | r # | normal! 1Gdd
  diffthis
  exe "setlocal bt=nofile bh=wipe nobl noswf ro ft=" . filetype
endfunction
com! DiffSaved call s:DiffWithSaved()


"Ctrl+f fix the last spell mistake
"From: https://stackoverflow.com/a/16481737/11019779
"By Jonas (https://stackoverflow.com/users/806536/jonas) CC BY-SA 3.0
"
"Note: spell checking must be enabled (:set spell)
imap <c-f> <c-g>u<Esc>[s1z=`]a<c-g>u
nmap <c-f> [s1z=<c-o>

"From: https://gist.github.com/brandonpittman/9d15134057c7267a88a8
function! ToggleSpellCheck()
  set spell!
  if &spell
    echo "Spellcheck ON"
  else
    echo "Spellcheck OFF"
  endif
endfunction

"------------------------------------
" Spell Check Key bindings
"------------------------------------
nmap <silent> <F6> :call ToggleSpellCheck()<CR>
nmap <silent> <F7> zg
"nmap <F8> [s
nmap <F9> ]s
nmap <F10> 1z=
"nmap <F2> z=

"Automatically open in RO mode if a swap file exists (i.e. 'do not prompt')
"https://unix.stackexchange.com/a/63732
autocmd SwapExists * let v:swapchoice = "o"

function! SetTabTwo()
  setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab
  echo 'Tab set to 2 spaces'
endfunction
nmap <silent> <F2> :call SetTabTwo()<CR>

function! SetTabThree()
  setlocal tabstop=3 softtabstop=3 shiftwidth=3 expandtab
  echo 'Tab set to 3 spaces'
endfunction
nmap <silent> <F3> :call SetTabThree()<CR>

function! SetTabFour()
  setlocal tabstop=4 softtabstop=4 shiftwidth=4 expandtab
  echo 'Tab set to 4 spaces'
endfunction
nmap <silent> <F4> :call SetTabFour()<CR>

function! SetTabEight()
  setlocal tabstop=8 softtabstop=8 shiftwidth=8 noexpandtab
  echo 'Tab set to tab (8)'
endfunction
nmap <silent> <F8> :call SetTabEight()<CR>
