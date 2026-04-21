set nocompatible


"Enable filetype detection"
set nocompatible
filetype off
set rtp+=~/.vim/bundle/Vundle.vim

"Enable plugins"
filetype plugin on


"syntax highlighting"
" syntax on	

filetype indent on
set expandtab
set shiftwidth=2
set smarttab
set nobackup

syntax enable

"fuzzy finder"
set complete-=i

"Vundle --------------------------------------------------------------------"

call vundle#begin()
Plugin 'VundleVim/Vundle.vim'
Plugin 'ycm-core/YouCompleteMe'

call vundle#end()            " required
filetype plugin indent on    " required



" PLUGINS ---------------------------------------------------------------- {{{

call plug#begin('~/.vim/plugged')

  " Plug 'vim-scripts/ctrlp.vim'

  Plug 'tpope/vim-commentary'

  Plug 'SirVer/ultisnips'

  Plug 'Yggdroot/indentLine'

  Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
  Plug 'junegunn/fzf.vim'

  "Plug 'catppuccin/vim', {'as': 'catppuccin'}"
  "Plug 'arcticicestudio/nord-vim'"
  Plug 'morhetz/gruvbox'

  Plug 'preservim/nerdtree'


  " Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
  " Plug 'junegunn/fzf.vim'

  Plug 'octol/vim-cpp-enhanced-highlight'

  Plug 'universal-ctags/ctags'

  Plug 'bluz71/vim-nightfly-colors', { 'as': 'nightfly' }

  " Plug 'girishji/vimcomplete'

  " Plug 'yuttie/comfortable-motion.vim'

call plug#end()
"CTRLP -----------------------------------------------------------------"
" let g:ctrlp_working_path_mode = 'ra'
" set wildignore+=*/tmp/*,*.so,*.swp,*.zip
" let g:ctrlp_user_command = ['.git', 'cd %s && git ls-files . -co - exclude-standard', 'find %s -type f']

"Indent Line ------------------------------------------------------------"
let g:indentLine_char       = '¦'
" let g:indentLine_setConceal = 0

"YCM --------------------------------------------------------------------"
nmap <leader>yth <Plug>(YCMTypeHierarchy)

"ULTISNIPS -------------------------------------------------------------- "

let g:UltiSnipsExpandTrigger = '<Tab>'
let g:UltiSnipsJumpsForwardTrigger = '<Tab>'
let g:UltiSnipsJumpsBackwardTrigger = '<S-Tab>'
let g:UltiSnipsSnippetDirectories = [$HOME. '/.vim/UltiSnips']

"GruvBox Theme ---------------------------------------------------------"
if (empty($TMUX) && getenv('TERM_PROGRAM') != 'Apple_Terminal')
  if (has("nvim"))
    "For Neovim 0.1.3 and 0.1.4 < https://github.com/neovim/neovim/pull/2198 >
    let $NVIM_TUI_ENABLE_TRUE_COLOR=1
  endif
  "For Neovim > 0.1.5 and Vim > patch 7.4.1799 < https://github.com/vim/vim/commit/61be73bb0f965a895bfb064ea3e55476ac175162 >
  "Based on Vim patch 7.4.1770 (`guicolors` option) < https://github.com/vim/vim/commit/8a633e3427b47286869aa4b96f2bfc1fe65b25cd >
  " < https://github.com/neovim/neovim/wiki/Following-HEAD#20160511 >
  if (has("termguicolors"))
    set termguicolors
  endif
endif

" colorscheme gruvbox
" Nightfly colorscheme -----------------------------------------------------"
colorscheme nightfly
set background=dark

" Compile LaTeX with pdflatex ----------------------------------------------"
nnoremap <leader>lc :w<CR>:!pdflatex -synctex=1 -interaction=nonstopmode %<CR>

"Open Zathura --------------------------------------------------------------"
nnoremap <leader>lo :!zathura %:r.pdf &<CR>

"NERDTree -----------------------------------------------------------------"
nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTree<CR>
nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>

"Extra Cpp ----------------------------------------------------------------"
let g:cpp_class_decl_highlight=1

"Comfortable motion -------------------------------------------------------"
let g:comfortable_motion_scroll_down_key = "j"
let g:comfortable_motion_scroll_up_key = "k"

"Find command ------------------------------------------------------------"
set path+=**
