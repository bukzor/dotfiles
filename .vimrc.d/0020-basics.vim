" the bare basics
set background=dark
try
  colorscheme gruvbox
catch /^Vim\%((\a\+)\)\=:E185:/ " catch error E123
  colorscheme desert
endtry

set number
set norelativenumber
set wrap                "wrap long lines

" columns
set colorcolumn+=+0,+1,+2  "visual indicator of maximum column

" show some whitespace characters, and make them look nice
set list
set listchars=tab:→·,extends:»,precedes:«,nbsp:␠,trail:␠

" cross-language defaults
set et sw=2 sts=2 sr  " two-space indents
set formatoptions-=t  " never auto-wrap text at 'textwidth'

" persist undo history between sessions, per-file
" (nvim keeps it under stdpath('state'); vim's default undodir=. would litter)
if has('nvim') | set undofile | endif

" inside tmux, synchronized output makes tmux repaint each changed line in
" full -- every line, for a scroll; see ~/.vim/testing.kb/keystroke-redraw-cost.md
if has('nvim') && !empty($TMUX) | set notermsync | endif
