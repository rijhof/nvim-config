" =============================================================================
" Neovim Configuration for WordPress/Twig/SCSS Development
" =============================================================================

" -----------------------------------------------------------------------------
" Plugin Manager (vim-plug)
" -----------------------------------------------------------------------------
" Install vim-plug if not present
let data_dir = stdpath('data') . '/site'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin(stdpath('data') . '/plugged')

" -----------------------------------------------------------------------------
" Syntax Highlighting
" -----------------------------------------------------------------------------
Plug 'lumiliet/vim-twig'                " Twig templates
Plug 'cakebaker/scss-syntax.vim'        " SCSS
Plug 'StanAngeloff/php.vim'             " Better PHP highlighting

" -----------------------------------------------------------------------------
" LSP & Completion
" -----------------------------------------------------------------------------
Plug 'neovim/nvim-lspconfig'            " LSP configurations
Plug 'hrsh7th/nvim-cmp'                 " Completion engine
Plug 'hrsh7th/cmp-nvim-lsp'             " LSP completion source
Plug 'hrsh7th/cmp-buffer'               " Buffer completion source
Plug 'hrsh7th/cmp-path'                 " Path completion source

" -----------------------------------------------------------------------------
" Linting & Formatting
" -----------------------------------------------------------------------------
Plug 'dense-analysis/ale'               " Async linting/fixing

" -----------------------------------------------------------------------------
" Navigation & Search
" -----------------------------------------------------------------------------
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'                 " Fuzzy finder
Plug 'preservim/nerdtree'               " File explorer

" -----------------------------------------------------------------------------
" Utilities
" -----------------------------------------------------------------------------
Plug 'editorconfig/editorconfig-vim'    " EditorConfig support
Plug 'tpope/vim-commentary'             " Easy commenting (gcc, gc)
Plug 'tpope/vim-surround'               " Surround text objects
Plug 'airblade/vim-gitgutter'           " Git diff in gutter

" -----------------------------------------------------------------------------
" PHP Specific
" -----------------------------------------------------------------------------
Plug 'phpactor/phpactor', {'for': 'php', 'do': 'composer install --no-dev -o'}

call plug#end()

" -----------------------------------------------------------------------------
" General Settings
" -----------------------------------------------------------------------------
set number                              " Line numbers
set relativenumber                      " Relative line numbers
set expandtab                           " Spaces instead of tabs
set tabstop=4                           " Tab width
set shiftwidth=4                        " Indent width
set smartindent                         " Smart indentation
set ignorecase                          " Case insensitive search
set smartcase                           " Case sensitive if uppercase
set termguicolors                       " True colors
set signcolumn=yes                      " Always show sign column
set updatetime=300                      " Faster updates
set hidden                              " Allow hidden buffers
set mouse=a                             " Mouse support

" -----------------------------------------------------------------------------
" ALE Configuration (Linting & Formatting)
" -----------------------------------------------------------------------------
let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'php': ['php_cs_fixer', 'pint'],
\   'javascript': ['prettier', 'eslint'],
\   'scss': ['prettier', 'stylelint'],
\   'css': ['prettier', 'stylelint'],
\   'twig': ['prettier'],
\   'html': ['prettier'],
\}

let g:ale_linters = {
\   'php': ['phpcs', 'phpstan'],
\   'javascript': ['eslint'],
\   'scss': ['stylelint'],
\}

let g:ale_fix_on_save = 1               " Auto-fix on save
let g:ale_lint_on_save = 1              " Lint on save
let g:ale_lint_on_text_changed = 'never' " Don't lint while typing
let g:ale_sign_error = '✗'
let g:ale_sign_warning = '⚠'
let g:ale_php_phpcs_standard = 'PSR12'

" -----------------------------------------------------------------------------
" FZF Configuration
" -----------------------------------------------------------------------------
" Use ripgrep if available
if executable('rg')
  let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --glob "!.git/*" --glob "!node_modules/*" --glob "!vendor/*" --glob "!dist/*"'
endif

" -----------------------------------------------------------------------------
" NERDTree Configuration
" -----------------------------------------------------------------------------
let NERDTreeShowHidden = 1
let NERDTreeIgnore = ['\.git$', 'node_modules', 'vendor', 'dist', '__pycache__']
let NERDTreeMinimalUI = 1

" Close NERDTree when opening a file
let NERDTreeQuitOnOpen = 1

" -----------------------------------------------------------------------------
" Key Mappings
" -----------------------------------------------------------------------------
let mapleader = " "                     " Space as leader key

" File navigation
nnoremap <leader>e :NERDTreeToggle<CR>
nnoremap <leader>f :Files<CR>
nnoremap <leader>g :Rg<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>h :History<CR>

" Quick save
nnoremap <leader>w :w<CR>

" ALE navigation
nmap <silent> [d <Plug>(ale_previous_wrap)
nmap <silent> ]d <Plug>(ale_next_wrap)
nnoremap <leader>af :ALEFix<CR>

" Split navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Clear search highlight
nnoremap <leader><space> :nohlsearch<CR>

" phpactor mappings (PHP only)
augroup PhpactorMappings
  autocmd!
  autocmd FileType php nmap <buffer> <Leader>u :PhpactorImportClass<CR>
  autocmd FileType php nmap <buffer> <Leader>mm :PhpactorContextMenu<CR>
  autocmd FileType php nmap <buffer> <Leader>nn :PhpactorNavigate<CR>
  autocmd FileType php nmap <buffer> gd :PhpactorGotoDefinition<CR>
  autocmd FileType php nmap <buffer> gr :PhpactorFindReferences<CR>
  autocmd FileType php nmap <buffer> K :PhpactorHover<CR>
augroup END

" -----------------------------------------------------------------------------
" LSP Configuration (Lua)
" -----------------------------------------------------------------------------
lua << EOF
local lspconfig = require('lspconfig')
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Intelephense for PHP (requires: npm i -g intelephense)
lspconfig.intelephense.setup{
  capabilities = capabilities,
  settings = {
    intelephense = {
      stubs = {
        "apache", "bcmath", "bz2", "calendar", "com_dotnet", "Core", "ctype",
        "curl", "date", "dba", "dom", "enchant", "exif", "FFI", "fileinfo",
        "filter", "fpm", "ftp", "gd", "gettext", "gmp", "hash", "iconv",
        "imap", "intl", "json", "ldap", "libxml", "mbstring", "meta",
        "mysqli", "oci8", "odbc", "openssl", "pcntl", "pcre", "PDO",
        "pdo_mysql", "Phar", "posix", "pspell", "readline", "Reflection",
        "session", "shmop", "SimpleXML", "snmp", "soap", "sockets", "sodium",
        "SPL", "sqlite3", "standard", "superglobals", "sysvmsg", "sysvsem",
        "sysvshm", "tidy", "tokenizer", "xml", "xmlreader", "xmlrpc",
        "xmlwriter", "xsl", "Zend OPcache", "zip", "zlib",
        "wordpress", "acf-pro", "wordpress-globals", "wp-cli", "woocommerce"
      },
      files = {
        maxSize = 5000000,
      },
    },
  },
}

-- TypeScript/JavaScript (requires: npm i -g typescript-language-server typescript)
lspconfig.ts_ls.setup{
  capabilities = capabilities,
}

-- CSS/SCSS (requires: npm i -g vscode-langservers-extracted)
lspconfig.cssls.setup{
  capabilities = capabilities,
}

-- nvim-cmp setup
local cmp = require('cmp')
cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'buffer' },
    { name = 'path' },
  }),
})
EOF
