" comment
vim9script
scriptencoding utf-8

let g:max_count = 10
let s:greeting = "Hello, \"world\"\n"
let b:buffer_var = 'single ''quoted'''
let w:ratio = 3.14e-2
let l:hex = 0xFF
const MAX_COUNT = 10

set number relativenumber
set tabstop=4 shiftwidth=4 expandtab
set background=dark
syntax on
filetype plugin indent on
colorscheme uaihu

highlight Normal guifg=#c0c0c0 guibg=#1e1e1e ctermfg=250 ctermbg=234
highlight link MyGroup Comment

function! s:Square(value) abort
  return a:value * a:value
endfunction

function! MyPlugin#Process(items, ...) range
  let l:total = 0
  let l:evens = filter(copy(a:items), 'v:val % 2 == 0')
  let l:map = {'key': 'value', "other": 2.5, 'list': [1, 2, 3]}
  for l:item in a:items
    if l:item > 2 && !empty(l:evens)
      let l:total += s:Square(l:item)
    elseif l:item ==# 3 || l:item =~? '^a'
      break
    else
      continue
    endif
  endfor
  while l:total > 0
    let l:total -= 50
  endwhile
  try
    throw 'bad'
  catch /^bad$/
    echohl ErrorMsg | echom v:exception | echohl None
  finally
    echo printf('%d %s', l:total, expand('<sfile>'))
  endtry
  return l:total
endfunction

augroup MyGroup
  autocmd!
  autocmd BufWritePre *.lua,*.vim :%s/\s\+$//e
  autocmd FileType markdown setlocal spell wrap
augroup END

command! -nargs=* -complete=file Open edit <args>
nnoremap <silent> <leader>f :Telescope find_files<CR>
inoremap jk <Esc>
let mapleader = ' '
if has('nvim') && exists('g:loaded_plugin')
  lua vim.notify("hello")
endif
