" Vim color file
" Designed to be used with the syntax files for KRL and Rapid
" Maintainer: Patrick Meiser-Knosowski <knosowski@graeffrobotics.de>
" Version: 2.0.0
" Last Change: 27. Dec 2026
"
" The old tortus.vim has not been maintained for a long time now.
" tortusless.vim has taken its place.
"
" Tip: If your terminal supports fewer than 256 colors, tortus 
"      looks best with dark yellow (aka brown) set to orange 
"      (#ff8000/255,128,0) in your color palette.
"
" Credits: Thorsten Maerz (torte.vim vimscript #111), 
"          Sergei Matusevich (motus.vim vimscript #1393) and 
"          Robert Melton (metacosm.vim vimscript #985) 
"          I learned a lot from their work. Thanks.
"
" Installation: copy this file to ~/.vim/colors/ directory and add 
"               "colorscheme tortus" to your ~/.vimrc file.

set background=dark
hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "tortus"

" make examples in help and markdown code more readable
highlight link helpExample        Operator
highlight link helpCommand        Operator
highlight link markdownCode       Operator
highlight link markdownCodeBlock  Operator

" GUI
" Primary stuff
highlight Normal            guibg=Black         guifg=Gray80        gui=NONE
highlight Visual            guibg=Gray          guifg=Black         gui=BOLD
highlight Search            guibg=Orange        guifg=Black         gui=BOLD
highlight CurSearch         guibg=Yellow        guifg=Black
" Cursor, lines, columns
highlight Cursor            guibg=#00ff00       guifg=Black         gui=BOLD
highlight CursorLine        guibg=Black                             gui=UNDERLINE 
highlight CursorColumn      guibg=#444444
highlight CursorLineNr      guibg=Black         guifg=Orange        gui=UNDERLINE,BOLD
highlight CursorLineSign    guibg=Black         guifg=Orange        gui=NONE
highlight FoldColumn        guibg=Black         guifg=White         gui=BOLD
highlight SignColumn        guibg=Black         guifg=Magenta       gui=NONE
highlight ColorColumn       guibg=#1c1c1c
highlight MatchParen        guibg=Purple        guifg=Yellow        gui=NONE
" Window borders
highlight StatusLine        guibg=#556600       guifg=#EEEEEE       gui=NONE
highlight StatusLineNC      guibg=#444444       guifg=#99BB00       gui=NONE
highlight VertSplit         guibg=#444444       guifg=#99BB00       gui=BOLD
" Replacements for hidden text
highlight Conceal           guibg=#404040       guifg=Orange        gui=NONE
highlight Folded            guibg=Black         guifg=#a0db35       gui=NONE
" Syntax items comments
highlight Comment                               guifg=#9090B0       gui=NONE
highlight Todo              guibg=#404040       guifg=White         gui=NONE
" Syntax items
highlight Label                                 guifg=#FFC030       gui=NONE
highlight Statement                             guifg=Yellow        gui=NONE
highlight Exception         guibg=Black         guifg=#FFC030       gui=NONE
highlight Movement          guibg=Black         guifg=#00f000       gui=NONE
highlight Continue                              guifg=#646423       gui=NONE
highlight Identifier        guibg=Black         guifg=#00eeee       gui=NONE
highlight Sysvars           guibg=Black         guifg=White         gui=NONE
highlight Function          guibg=Black         guifg=#00dddd       gui=NONE
highlight BuildInFunction   guibg=Black         guifg=#00aaaa       gui=NONE
highlight Type                                                      gui=NONE
highlight Typedef           guibg=Black         guifg=#b0e020       gui=NONE
highlight StorageClass      guibg=Black         guifg=#a0db35       gui=NONE
highlight Operator          guibg=Black         guifg=#f05400       gui=NONE
highlight Delimiter         guibg=Black         guifg=#ff7800       gui=NONE
highlight Constant          guibg=Black         guifg=Orange        gui=NONE
highlight String            guibg=#181818       guifg=Orange        gui=NONE
highlight SpecialChar       guibg=#181818       guifg=#ff7800       gui=NONE
" Menus
highlight Pmenu             guibg=Gray20        guifg=White         gui=NONE
highlight PmenuSel          guibg=#00ff00       guifg=Black         gui=NONE
highlight WildMenu          guibg=Cyan          guifg=Black         gui=NONE
" Nontext stuff
highlight NonText                               guifg=#B09090       gui=BOLD
highlight SpecialKey                            guifg=#FF3030       gui=NONE
" Tabs, see also highlight Title
highlight! link TabLine      StatusLineNC
highlight! link TabLineFill  StatusLineNC
highlight! link TabLineSel   StatusLine
" Interaction
highlight Title                                 guifg=#DDCC77       gui=NONE
highlight ModeMsg                                                   gui=BOLD
highlight MoreMsg                                                   gui=BOLD
highlight Question                                                  gui=BOLD
" Diff
highlight DiffDelete        guibg=#004646       guifg=#007070       gui=NONE
highlight DiffAdd           guibg=#000046                           gui=NONE
highlight DiffChange        guibg=#460000                           gui=NONE
highlight DiffText          guibg=#8c0000                           gui=NONE
" Quickfix
highlight QuickFixLine      guibg=Yellow        guifg=Black

" Console
" Primary stuff
highlight Normal                ctermbg=Black       ctermfg=LightGray     cterm=NONE
highlight Visual                ctermbg=Gray        ctermfg=Black         cterm=NONE
highlight Search                ctermbg=Yellow      ctermfg=Black
highlight CurSearch             ctermbg=Yellow      ctermfg=Black
" Cursor, lines, columns
highlight Cursor                ctermbg=Green       ctermfg=Black         cterm=BOLD
highlight CursorLine            ctermbg=DarkBlue                          cterm=UNDERLINE
highlight CursorLineNr          ctermbg=Black       ctermfg=Red           cterm=UNDERLINE,BOLD
highlight CursorLineSign        ctermbg=Black       ctermfg=Yellow        cterm=NONE
highlight FoldColumn            ctermbg=Black       ctermfg=White         cterm=BOLD
highlight SignColumn            ctermbg=Black       ctermfg=Magenta       cterm=NONE
highlight ColorColumn           ctermbg=DarkGray    ctermfg=White
highlight MatchParen            ctermbg=Magenta     ctermfg=Yellow        cterm=NONE
" Window borders
highlight StatusLine            ctermbg=Gray        ctermfg=Black         cterm=NONE
highlight StatusLineNC          ctermbg=DarkGray    ctermfg=Gray          cterm=NONE
highlight VertSplit             ctermbg=DarkGray    ctermfg=Gray          cterm=BOLD
" Replacements for hidden text
highlight Conceal               ctermbg=DarkGray    ctermfg=Brown         cterm=NONE
highlight Folded                ctermbg=Black       ctermfg=Green         cterm=NONE
" Syntax items comments
highlight Comment                                   ctermfg=DarkGray      cterm=NONE
highlight Todo                  ctermbg=DarkGray    ctermfg=White         cterm=NONE
" Syntax items
highlight Label                 ctermbg=Black       ctermfg=Brown         cterm=NONE
highlight Statement             ctermbg=Black       ctermfg=Yellow        cterm=NONE
highlight Exception             ctermbg=Black       ctermfg=Brown         cterm=NONE
highlight Movement              ctermbg=Black       ctermfg=Green         cterm=NONE
highlight Continue              ctermbg=Black       ctermfg=Yellow        cterm=NONE
highlight Identifier            ctermbg=Black       ctermfg=DarkCyan      cterm=NONE
highlight Sysvars               ctermbg=Black       ctermfg=White         cterm=NONE
highlight Function              ctermbg=Black       ctermfg=Cyan          cterm=NONE
highlight BuildInFunction       ctermbg=Black       ctermfg=DarkCyan      cterm=NONE
highlight Type                                      ctermfg=DarkGreen     cterm=NONE
highlight Typedef                                   ctermfg=DarkGreen     cterm=NONE
highlight StorageClass                              ctermfg=DarkGreen     cterm=NONE
highlight Operator              ctermbg=Black       ctermfg=Brown         cterm=NONE
highlight Delimiter                                 ctermfg=Brown         cterm=NONE
highlight Constant              ctermbg=Black       ctermfg=White         cterm=NONE
highlight String                ctermbg=Black       ctermfg=White         cterm=NONE
highlight SpecialChar           ctermbg=DarkGray    ctermfg=Brown         cterm=NONE
highlight Special                                   ctermfg=Brown         cterm=NONE
highlight PreProc                                   ctermfg=Magenta       cterm=NONE
highlight Underlined            ctermbg=DarkGray    ctermfg=White         cterm=UNDERLINE
" Menus
highlight Pmenu                 ctermbg=DarkGray    ctermfg=White         cterm=NONE
highlight PmenuSel              ctermbg=Green       ctermfg=Black         cterm=NONE
highlight WildMenu              ctermbg=Cyan        ctermfg=Black         cterm=NONE
" Nontext stuff
highlight NonText                                   ctermfg=DarkRed       cterm=NONE
highlight SpecialKey                                ctermfg=Red           cterm=NONE
" Tabs are linked in the GUI part of this file, see also highlight Title
" Interaction
highlight Title                                     ctermfg=Yellow        cterm=NONE
" Diff
highlight DiffDelete            ctermbg=DarkCyan                          cterm=NONE
highlight DiffAdd               ctermbg=Blue                              cterm=NONE
highlight DiffChange            ctermbg=DarkRed                           cterm=NONE
highlight DiffText              ctermbg=DarkRed     ctermfg=White         cterm=NONE
" Quickfix
highlight QuickFixLine          ctermbg=Yellow      ctermfg=Black

" Console with 256 colors (Claude Code addition)
" Colors 0-15 depend on the palette of the terminal, these do not
if &t_Co >= 256
  " Fix <256-Color cursorline, Underline should work here, so no ctermbg needed
  highlight CursorLine          ctermbg=Black
  " Gray
  highlight ColorColumn         ctermbg=234         ctermfg=NONE
  " Orange
  highlight Search              ctermbg=214
  highlight CursorLineNr                            ctermfg=214
  highlight CursorLineSign                          ctermfg=214
  highlight Conceal             ctermbg=238         ctermfg=214
  highlight Label                                   ctermfg=220
  highlight Exception                               ctermfg=220
  highlight Operator                                ctermfg=202
  highlight Delimiter                               ctermfg=208
  highlight Constant                                ctermfg=214
  highlight String              ctermbg=234         ctermfg=214
  highlight SpecialChar         ctermbg=234         ctermfg=208
  highlight Special                                 ctermfg=214
  " Green
  highlight StatusLine          ctermbg=58          ctermfg=255
  highlight StatusLineNC        ctermbg=238         ctermfg=106
  highlight VertSplit           ctermbg=238         ctermfg=106
  highlight Folded                                  ctermfg=149
  highlight Type                                    ctermfg=83
  highlight Typedef                                 ctermfg=148
  highlight StorageClass                            ctermfg=149
  highlight Continue                                ctermfg=58
  " Diff
  highlight DiffDelete          ctermbg=23          ctermfg=30
  highlight DiffAdd             ctermbg=17
  highlight DiffChange          ctermbg=52
  highlight DiffText            ctermbg=88          ctermfg=NONE
endif

" vim:sw=2 sts=2 et
