set nocursorline
set nocursorcolumn
set nowrap  " wrapping makes cursorcolumn terribly ugly
silent! set diffopt+=followwrap
set cursorlineopt=number,screenline


" The active window gets a cursorline always, and a cursorcolumn only while
" the cursor rests: a moving column changes every screen line on every
" keystroke, which multiplies what the terminal must redraw
" (testing.kb/keystroke-redraw-cost.md).
augroup cursorline_stuff
  autocmd!

  au VimEnter,WinEnter * setlocal cursorline
  au User DiffModeEnter,DiffModeExit setlocal cursorline
  au WinLeave * setlocal nocursorcolumn | if !&cursorbind | setlocal nocursorline | endif

  au CursorHold,CursorHoldI * setlocal cursorcolumn
  au CursorMoved,CursorMovedI * if &l:cursorcolumn | setlocal nocursorcolumn | endif
augroup END
