" ── Core Settings ──────────────────────────────────────────
syntax on
set termguicolors
set background=dark

set number
set cursorline
set scrolloff=5
set backspace=indent,eol,start

" Indentation (4 spaces, no raw tabs)
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent

" Search
set ignorecase
set smartcase
set incsearch
set hlsearch

" Key Mappings
let mapleader = " "
nnoremap <silent> <leader>h :nohlsearch<CR>
nnoremap <leader>w :w<CR>

" ── Gruvbox Palette Overrides ──────────────────────────────
" Editor UI
highlight Normal       guibg=#282828 guifg=#ebdbb2
highlight CursorLine   guibg=#3c3836 cterm=NONE
highlight CursorLineNr guifg=#fabd2f gui=bold
highlight LineNr       guifg=#928374 guibg=#282828
highlight Visual       guibg=#689d6a guifg=#282828
highlight Search       guibg=#fabd2f guifg=#282828
highlight IncSearch    guibg=#b8bb26 guifg=#282828
highlight MatchParen   guibg=#3c3836 guifg=#fabd2f gui=bold
highlight VertSplit    guibg=#282828 guifg=#3c3836 gui=NONE
highlight StatusLine   guibg=#3c3836 guifg=#ebdbb2 gui=bold
highlight StatusLineNC guibg=#282828 guifg=#928374 gui=NONE

" Syntax Tokens
highlight Comment      guifg=#928374 gui=italic
highlight Constant     guifg=#d3869b
highlight String       guifg=#b8bb26
highlight Character    guifg=#b8bb26
highlight Identifier   guifg=#ebdbb2
highlight Function     guifg=#fabd2f gui=bold
highlight Statement    guifg=#fb4934
highlight PreProc      guifg=#8ec07c
highlight Type         guifg=#fabd2f
highlight Special      guifg=#fe8019
highlight Underlined   guifg=#83a598 gui=underline
highlight Error        guibg=#fb4934 guifg=#282828
highlight Todo         guibg=#fabd2f guifg=#282828 gui=bold
