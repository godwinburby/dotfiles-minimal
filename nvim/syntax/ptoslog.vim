" PTOS Log Syntax Highlighting
" Place at: %LOCALAPPDATA%\nvim\syntax\ptoslog.vim
"
" Every log line looks like:
"   2026-03-11 type=expense domain=self amount=120 tag=auto | note text

if exists("b:current_syntax")
  finish
endif

" ----------------------------------------------------------
" ORDER MATTERS — more specific patterns first
" ----------------------------------------------------------

" NOTE — everything after | (match first so it doesn't get overridden)
syntax match PtosNote /|.*$/ contains=NONE

" DATE — YYYY-MM-DD at start of line
syntax match PtosDate /^\d\{4}-\d\{2}-\d\{2}/

" NUMERIC VALUES — =digits only
syntax match PtosNumber /=\d\+\>/

" TAG VALUES — tag=word (before generic value so tag gets its own colour)
syntax match PtosTag /\(tag=\)\zs[a-zA-Z0-9_]\+/

" STRING VALUES — =word (any key=value where value is not digits)
syntax match PtosValue /=[a-zA-Z_][a-zA-Z0-9_]*/

" KEYS — word immediately before = sign
syntax match PtosKey /\<[a-zA-Z_][a-zA-Z0-9_]*=/me=e-1

" ----------------------------------------------------------
" COLOURS — direct hex, no theme dependency
" Tuned for dark backgrounds
" ----------------------------------------------------------

" Date        — soft cyan, bold
highlight PtosDate   guifg=#56b6c2 gui=bold

" Keys        — soft blue
highlight PtosKey    guifg=#61afef gui=none

" String values — green
highlight PtosValue  guifg=#98c379 gui=none

" Numbers     — orange, bold
highlight PtosNumber guifg=#d19a66 gui=bold

" Tag values  — yellow/gold (stands out from other values)
highlight PtosTag    guifg=#e5c07b gui=none

" Note        — grey italic (secondary information)
highlight PtosNote   guifg=#7f848e gui=italic

let b:current_syntax = "ptoslog"
