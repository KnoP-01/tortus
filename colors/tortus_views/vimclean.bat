@echo off
setlocal
set "KNOP=%~dp0..\..\.."
set "KNOP=%KNOP:\=/%"

gvim --clean ^
  --cmd "set rtp^=%KNOP%/krl-for-vim9,%KNOP%/rapid-for-vim,%KNOP%/tortus" ^
  --cmd "let g:krlFoldLevel=2" ^
  -c "colorscheme tortus" ^
  -c "set guioptions-=m guioptions-=T guioptions-=L guioptions-=r" ^
  -c "set guifont=Consolas:h11:qANTIALIASED" ^
  -c "set nowrap columns=160 lines=40"^
  -c "set number foldcolumn=1"
