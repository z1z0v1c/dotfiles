" -----------------------------------------------------------
" 1. BASIC SETTINGS
" -----------------------------------------------------------

set nocompatible                                            " Disable Vi compatibility mode (must be first).
set encoding=utf-8                                          " Use UTF-8 internally.
set fileencoding=utf-8                                      " Save files using UTF-8 encoding.
set fileformat=unix                                         " Use Unix line endings (LF).
set backspace=indent,eol,start                              " Allow backspace over indentation, line breaks and insert start.
set mouse=a                                                 " Enable mouse support in all Vim modes.
set hidden                                                  " Allow switching buffers without saving.
set autoread                                                " Reload files changed outside Vim when possible.
set autowrite                                               " Automatically save before certain commands.
set confirm                                                 " Ask before abandoning unsaved changes.

set number                                                  " Display absolute line numbers.
set relativenumber                                          " Display relative line numbers.
set cursorline                                              " Highlight the current line.
set signcolumn=yes                                          " Always reserve space for diagnostic signs.
set ruler                                                   " Display cursor position.
set showcmd                                                 " Display incomplete commands in the status area.
set showmatch                                               " Briefly highlight matching brackets.
set matchtime=2                                             " Set matching bracket highlight duration.

set nowrap                                                  " Do not wrap long lines.
set scrolloff=5                                             " Keep five lines visible above/below the cursor.
set sidescrolloff=5                                         " Keep five columns visible horizontally.
set tabstop=4                                               " Display a tab character as four spaces.
set shiftwidth=4                                            " Use four spaces for automatic indentation.
set softtabstop=4                                           " Make Tab and Backspace behave like four spaces.
set expandtab                                               " Convert inserted tabs into spaces.
set smartindent                                             " Enable smart automatic indentation.
set autoindent                                              " Copy indentation from the previous line.

set ignorecase                                              " Ignore case in searches by default.
set smartcase                                               " Make searches case-sensitive if uppercase is used.
set incsearch                                               " Highlight matches while typing a search.
set hlsearch                                                " Highlight all search matches.
set gdefault                                                " Apply substitutions globally on each line by default.

set wildmenu                                                " Enable an enhanced command-line completion menu.
set wildmode=longest:full,full                              " Configure command-line completion behavior.
set wildignore+=*.o,*.obj,*.pyc                             " Ignore common generated files.
set wildignore+=*.jpg,*.jpeg,*.png,*.gif                    " Ignore image files in completion.
set wildignore+=*/node_modules/*,*/vendor/*                 " Ignore common dependency directories.

set updatetime=300                                          " Reduce delay for CursorHold events and diagnostics.
set timeoutlen=500                                          " Wait 500ms for a mapped key sequence to complete.
set ttimeoutlen=10                                          " Reduce terminal key-code timeout.

set splitbelow                                              " Open horizontal splits below the current window.
set splitright                                              " Open vertical splits to the right.
set equalalways                                             " Keep split windows approximately equal in size.

set undofile                                                " Enable persistent undo history.
set undodir=$HOME/.vim/undodir                              " Store undo history in this directory.

if !isdirectory(expand('~/.vim/undodir'))
    call mkdir(expand('~/.vim/undodir'), 'p')               " Create the undo directory if missing.
endif

set noswapfile                                              " Disable swap files.
set nobackup                                                " Do not create backup files automatically.
set nowritebackup                                           " Do not create temporary backup files when writing.

set laststatus=2                                            " Always display the status line.
set showtabline=2                                           " Always display the tab line.
set cmdheight=1                                             " Use one line for the command area.
set shortmess+=c                                            " Reduce completion messages.
set completeopt=menuone,noinsert,noselect                   " Configure completion popup behavior.
set pumheight=10                                            " Limit completion popup height.

set termguicolors                                           " Enable 24-bit terminal colors when supported.
set background=dark                                         " Prefer dark colorscheme variants.
set clipboard=unnamedplus                                   " Use the system clipboard when Vim has clipboard support.


" -----------------------------------------------------------
" 2. LEADER KEY AND GENERAL KEYBINDINGS
" -----------------------------------------------------------

let mapleader=","                                           " Use comma as the leader key.
let maplocalleader=","                                      " Use comma as the local leader key.

let g:highlightedyank_highlight_duration = 150              " Higlight yanked text for 150 ms

inoremap <C-j> <ESC>                                        " Remap escape for insert mode

nnoremap <leader>w :write<CR>                               " Save the current file.
nnoremap <leader>q :quit<CR>                                " Close the current window.
nnoremap <leader>ww :wq<CR>                                 " Save the current file and quit.
nnoremap <leader>qq :q!<CR>                                 " Force quit
nnoremap <leader>Q :qa<CR>                                  " Close all windows.

nnoremap <leader>v :vsplit<CR>                              " Create a vertical split.
nnoremap <leader>h :split<CR>                               " Create a horizontal split.
nnoremap <leader>c :close<CR>                               " Close the current window.

nnoremap <C-h> <C-w>h                                       " Move to the window on the left.
nnoremap <C-j> <C-w>j                                       " Move to the window below.
nnoremap <C-k> <C-w>k                                       " Move to the window above.
nnoremap <C-l> <C-w>l                                       " Move to the window on the right.

nnoremap <leader>tn :tabnew<CR>                             " Create a new tab.
nnoremap <leader>tc :tabclose<CR>                           " Close the current tab.
nnoremap <leader>to :tabonly<CR>                            " Close all other tabs.
nnoremap <leader>1 1gt                                      " Switch to tab 1.
nnoremap <leader>2 2gt                                      " Switch to tab 2.
nnoremap <leader>3 3gt                                      " Switch to tab 3.

nnoremap <leader>bn :bnext<CR>                              " Switch to the next buffer.
nnoremap <leader>bp :bprevious<CR>                          " Switch to the previous buffer.
nnoremap <leader>bd :bdelete<CR>                            " Delete the current buffer.
nnoremap <leader>bl :buffers<CR>                            " List all open buffers.

nnoremap <leader>n :set number! relativenumber!<CR>         " Toggle line numbers.
nnoremap <leader>hl :nohlsearch<CR>                         " Clear search highlighting.

" Move selected text up and down in visual mode.
xnoremap J :move '>+1<CR>gv=gv                              " Move selected lines down.
xnoremap K :move '<-2<CR>gv=gv                              " Move selected lines up.

" Keep the cursor centered when jumping through search results.
nnoremap n nzz                                              " Go to the next search match and center it.
nnoremap N Nzz                                              " Go to the previous search match and center it.

" Keep the cursor centered when scrolling.
nnoremap <C-d> <C-d>zz                                      " Scroll down and center the cursor.
nnoremap <C-u> <C-u>zz                                      " Scroll up and center the cursor.


" -----------------------------------------------------------
" 3. VIM-PLUG: PLUGIN MANAGER
" -----------------------------------------------------------

if filereadable(expand('~/.vim/autoload/plug.vim'))         " Load vim-plug only if it has already been installed.
    call plug#begin('~/.vim/plugged')                       " Set the plugin installation directory.

    " Colorschemes.
    Plug 'morhetz/gruvbox'                                  " Gruvbox colorscheme.

    " File explorer and icons.
    Plug 'ryanoasis/vim-devicons'                           " Add icons to supported file explorers.
    Plug 'preservim/nerdtree'                               " Add a file tree explorer.
    Plug 'tiagofumo/vim-nerdtree-syntax-highlight'          " Highlight NERDTree file types.

    " Editing improvements.
    Plug 'machakann/vim-highlightedyank'                    " Highlight text after yanking.

    " Git integration.
    Plug 'tpope/vim-fugitive'                               " Integrate Git commands into Vim.
    Plug 'tpope/vim-commentary'                             " Comment and uncomment code.

    " Go development.
    Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }      " Add Go-specific commands and tools.

    " Language server and completion.
    Plug 'prabirshrestha/vim-lsp'                           " Add Language Server Protocol support.
    Plug 'mattn/vim-lsp-settings'                           " Simplify language server configuration.
    Plug 'prabirshrestha/asyncomplete.vim'                  " Provide asynchronous completion.
    Plug 'prabirshrestha/asyncomplete-lsp.vim'              " Connect completion to LSP.

    call plug#end()                                         " Finish declaring plugins.
else
    echohl WarningMsg                                       " Set warning message highlighting.
    echom 'vim-plug is missing. Run the setup.sh script or install vim-plug.'
    echohl None                                             " Restore normal message highlighting.
endif


" -----------------------------------------------------------
" 4. COLORSCHEME
" -----------------------------------------------------------

" Define the colorschemes from which Vim will randomly choose.
let s:themes = ['catppuccin', 'desert', 'habamax', 'lunaperche', 'novum', 'slate', 'sorbet']

" Keep only themes that are actually available in the runtime path.
let s:available_themes = filter(copy(s:themes), 'globpath(&runtimepath, "colors/" . v:val . ".vim") !=# ""')

" Choose a random available theme.
if !empty(s:available_themes)
    " Select a random theme.
    let s:theme = s:available_themes[rand() % len(s:available_themes)] 
    " Apply the selected colorscheme.
    execute 'colorscheme ' . s:theme 
else
    " Use Vim's built-in fallback colorscheme.
    colorscheme habamax 
endif


" -----------------------------------------------------------
" 5. NERDTREE: FILE EXPLORER
" -----------------------------------------------------------

let g:NERDTreeShowHidden=1                                  " Show hidden files and directories.
let g:NERDTreeMinimalUI=1                                   " Use a minimal file tree interface.
let g:NERDTreeDirArrows=1                                   " Use arrows to indicate expandable directories.
let g:NERDTreeWinSize=30                                    " Set the file tree width to 30 columns.
let g:NERDTreeQuitOnOpen=0                                  " Keep NERDTree open when opening a file.
let g:NERDTreeAutoDeleteBuffer=1                            " Remove buffers when files are deleted.

nnoremap <leader>e :NERDTreeToggle<CR>                      " Toggle NERDTree.
nnoremap <leader>f :NERDTreeFind<CR>                        " Reveal the current file in NERDTree.

augroup NERDTreeStartup                                     " Create a dedicated autocommand group for NERDTree startup.
    " autocmd!                                              " Remove previous commands in this group.
    autocmd StdinReadPre * let s:std_in = 1                 " Record whether Vim is receiving input from standard input.
    autocmd VimEnter * call s:OpenNERDTreeIfAppropriate()   " Run the startup function after Vim has initialized.
augroup END

function! s:OpenNERDTreeIfAppropriate() abort               " Define the function that decides whether NERDTree should open.
    if exists('$VIM_DOTFILES_INSTALL')                      " Do not open NERDTree during automated plugin installation.
        return
    endif

    if exists('s:std_in')                                   " Do not open NERDTree when Vim receives standard input.
        return
    endif

    if argc() == 0                                          " Open NERDTree when Vim starts without a file argument.
        NERDTree
        return
    endif

    if argc() == 1 && isdirectory(argv(0))                  " Open NERDTree when Vim is started with a directory argument.
        execute 'NERDTree ' . fnameescape(argv(0))
        wincmd p                                            " Return focus to the previous window.
    endif
endfunction


" -----------------------------------------------------------
" 6. GIT INTEGRATION
" -----------------------------------------------------------

nnoremap <leader>gs :Git<CR>                                " Open the Git status window.
nnoremap <leader>gd :Gdiffsplit<CR>                         " Show the Git diff in a split.
nnoremap <leader>gc :Git commit<CR>                         " Start a Git commit.
nnoremap <leader>gp :Git push<CR>                           " Push commits to the remote repository.
nnoremap <leader>gl :Git log<CR>                            " Display the Git commit history.
nnoremap <leader>ga :Git add %<CR>                          " Stage the current file.


" -----------------------------------------------------------
" 7. GO DEVELOPMENT SETTINGS
" -----------------------------------------------------------

augroup GoSettings                                          " Apply the following settings only to Go files.
    " autocmd!                                              " Clear previous commands in this group.
    autocmd FileType go setlocal tabstop=4                  " Display Go tabs as four spaces.
    autocmd FileType go setlocal shiftwidth=4               " Use four columns for indentation.
    autocmd FileType go setlocal softtabstop=4              " Use four columns when inserting tabs.
    autocmd FileType go setlocal noexpandtab                " Use actual tabs, as required by Go formatting.
    autocmd FileType go setlocal colorcolumn=100            " Display a guide at column 100.
    autocmd FileType go setlocal textwidth=0                " Do not automatically wrap Go source lines.
    autocmd FileType go setlocal formatoptions-=c           " Do not automatically wrap comments.
    autocmd FileType go setlocal formatoptions-=r           " Do not continue comments on Enter.
    autocmd FileType go setlocal formatoptions-=o           " Do not continue comments with o or O.

    autocmd FileType go let g:go_fmt_command = 'goimports'  " Run goimports automatically when saving Go files.
    autocmd FileType go let g:go_fmt_autosave = 1
augroup END

let g:go_gopls_enabled = 0                                  " Disable vim-go's own gopls integration because vim-lsp handles LSP.
let g:go_auto_type_info = 0                                 " Disable automatic type information popups.

let g:go_highlight_types = 1                                " Highlight Go syntax.
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1

augroup GoMappings                                          " Go-specific commands.
    " autocmd!                                              " Clear previous commands in this group.
    autocmd FileType go nnoremap <buffer> <leader>gr :GoRun<CR>         " Run the current Go package.
    autocmd FileType go nnoremap <buffer> <leader>gb :GoBuild<CR>       " Build the current Go package.
    autocmd FileType go nnoremap <buffer> <leader>gt :GoTest<CR>        " Run Go tests.
    autocmd FileType go nnoremap <buffer> <leader>gf :GoTestFunc<CR>    " Run the test for the current function.
    autocmd FileType go nnoremap <buffer> <leader>gcov :GoCoverage<CR>  " Show test coverage.
    autocmd FileType go nnoremap <buffer> <leader>gv :GoVet<CR>         " Run go vet.
    autocmd FileType go nnoremap <buffer> <leader>gi :GoImports<CR>     " Organize imports.
    autocmd FileType go nnoremap <buffer> <leader>gfmt :GoFmt<CR>       " Format the current Go file.
augroup END


" -----------------------------------------------------------
" 8. GOLANG LANGUAGE SERVER (gopls)
" -----------------------------------------------------------

if executable('gopls')                                      " Register gopls with vim-lsp if it is available.
    augroup GoLSP
        autocmd!

        " Register gopls when vim-lsp initializes.
        autocmd User lsp_setup call lsp#register_server({
            \ 'name': 'gopls',
            \ 'cmd': {server_info->['gopls']},
            \ 'allowlist': ['go']
            \ })

        " Configure buffer-local LSP keybindings when LSP attaches.
        autocmd User lsp_buffer_enabled call s:ConfigureLSPMappings()
    augroup END
endif

function! s:ConfigureLSPMappings() abort                    " Define LSP keybindings for buffers with an active language server.
    nnoremap <buffer> gd :LspDefinition<CR>                 " Jump to the definition.
    nnoremap <buffer> gr :LspReferences<CR>                 " Find references.
    nnoremap <buffer> gi :LspImplementation<CR>             " Jump to the implementation.
    nnoremap <buffer> K :LspHover<CR>                       " Show documentation and type information.
    nnoremap <buffer> <leader>rn :LspRename<CR>             " Rename a symbol.
    nnoremap <buffer> <leader>lf :LspDocumentFormatSync<CR> " Format the document using LSP.
endfunction


" -----------------------------------------------------------
" 9. ASYNCHRONOUS CODE COMPLETION
" -----------------------------------------------------------

augroup AsyncCompletion                                     " Configure the LSP completion source after asyncomplete initializes.
    " autocmd!                                              " Clear previous commands in this group.

    " Register the LSP completion source for Go files.
    " autocmd User asyncomplete_setup call asyncomplete#register_source(
    "     \ asyncomplete#sources#lsp#get_source_options({
    "     \ 'name': 'lsp',
    "     \ 'allowlist': ['go']
    "     \ })
    "     \ )

    autocmd!

    " Register LSP completion source after initialization.
    autocmd User asyncomplete_setup
        \ if exists('*asyncomplete#sources#lsp#get_source_options') |
        \ call asyncomplete#register_source(
        \     asyncomplete#sources#lsp#get_source_options({
        \         'name': 'lsp',
        \         'allowlist': ['go']
        \     })) |
        \ endif
augroup END

" -----------------------------------------------------------
" 10. AUTOMATIC FILE TYPE DETECTION
" -----------------------------------------------------------

filetype plugin indent on                                   " Enable file type detection, plugins and indentation.
syntax enable                                               " Enable syntax highlighting.

