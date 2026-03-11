" Detect PTOS .log files and apply ptoslog syntax
" Place at: %LOCALAPPDATA%\nvim\ftdetect\ptoslog.vim
"
" Use BufWinEnter to override any default filetype nvim assigns to .log files

autocmd BufRead,BufNewFile *.log set filetype=ptoslog
autocmd BufWinEnter *.log set filetype=ptoslog
