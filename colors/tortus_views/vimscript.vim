" Example VimScript file
" TODO: Make non-aligned status the norm
if exists('g:loaded_example') || &compatible
  finish
endif
let g:loaded_example = 1

let s:colors = {'name': 'tortus', 'dark': v:true, 'contrast': 0.95}

" Greeting {{{
function! s:Greet(name, ...) abort
  let l:count = get(a:000, 0, 3)
  for l:i in range(1, l:count)
    if l:i % 2 == 0 && a:name !~# '^\s*$'
      echomsg printf("%d:\tHello %s!", l:i, a:name)
    endif
  endfor
  return strlen(a:name) > 0 ? l:count : -1
endfunction " }}}

function! s:NewFunc()
endfunction

" Commands and mappings {{{
command! -nargs=1 -bang Greet call s:Greet(<q-args>, 4)
nnoremap <silent> <Leader>g :<C-u>Greet Vim<CR>
augroup example
  autocmd!
  autocmd BufReadPost *.src,*.mod setlocal expandtab shiftwidth=2
augroup END " }}}

try
  call s:Greet(s:colors.name)
catch /^Vim\%((\a\+)\)\=:E/
  echohl ErrorMsg | echo v:exception | echohl None
endtry
