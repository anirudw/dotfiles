" ── Core ───────────────────────────────────────────────────
syntax on
set termguicolors
set background=dark
set number cursorline scrolloff=5 backspace=indent,eol,start

" ── Indentation ────────────────────────────────────────────
set tabstop=4 shiftwidth=4 expandtab smartindent

" ── Search ─────────────────────────────────────────────────
set ignorecase smartcase incsearch hlsearch

" ── Keys ───────────────────────────────────────────────────
let mapleader = " "
nnoremap <silent> <leader>h :nohlsearch<CR>
nnoremap <leader>w :w<CR>

" ── Colors (Gruvbox) ───────────────────────────────────────
highlight Normal       guibg=#282828 guifg=#ebdbb2
highlight LineNr       guifg=#928374 guibg=#282828
highlight Visual       guibg=#689d6a guifg=#282828
highlight Search       guibg=#fabd2f guifg=#282828
highlight Comment      guifg=#928374 gui=italic
highlight Constant     guifg=#b16286
highlight String       guifg=#b8bb26
highlight Function     guifg=#fabd2f gui=bold
highlight Statement    guifg=#fb4934
highlight Type         guifg=#fabd2f
highlight Special      guifg=#fe8019
highlight PreProc      guifg=#8ec07c
highlight CursorLine   guibg=#3c3836 gui=NONE cterm=NONE
highlight CursorLineNr guifg=#fabd2f guibg=#3c3836 gui=bold cterm=bold
highlight EndOfBuffer  guifg=#b8bb26 guibg=#282828
