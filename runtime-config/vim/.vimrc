"能使鼠标在vi文档内进行点击“
" set mouse=a

 "显示绝对行号"
 set number

 "语法高亮
 syntax on
 "syntax enable
 
 "配色方案:murphy、ron、default、desert、blue、delek、evening、morning、
 "peachpuff、slate、darkblue、industry、torte、elflord、koehler、pablo、
 "shine、zellner
 "在vim 命令模式下输入“:colorscheme <空格> ctrl + d”就可以看见
 "colorscheme elflord
 "colorscheme murphy
 colorscheme desert

 "高亮显示当前光标所在的行
 set cursorline

 "显示相对行号
 set relativenumber

 "高亮搜索
 set hlsearch

 "总是显示状态栏
 set laststatus=2

 " TagList
 let Tlist_Show_One_File=1
 let Tlist_Exit_OnlyWindow=1
 
 " WinManager
 let g:winManagerWindowLayout='FileExplorer|TagList'
 nmap wm :WMToggle<cr>
 
 " Omnicompletion
 set nocp
 "开启文件类型检测、插件加载和自动缩进功能
 filetype plugin indent on
 
 "设置智能补全选项
 set completeopt=menu,menuone,noselect
 "set completeopt=longest,menu

 "对于 C/C++ 文件，设置 omni 补全函数
 " au FileType c,cpp setlocal omnifunc=ccomplete#Complete 

 " Indent
 set smartindent
 set expandtab

 " 自动缩进
 set autoindent
 set cindent
 " Tab键的宽度
 set tabstop=4
 " 统一缩进为4
 set softtabstop=4
 set shiftwidth=4

 " 将tab替换为空格
 nmap tt :%s/\t/    /g<CR>

 set foldenable      " 允许折叠  
 set foldmethod=manual   " 手动折叠

 nmap <C-\>s :cs find s <C-R>=expand("<cword>")<CR><CR>
 nmap <C-\>g :cs find g <C-R>=expand("<cword>")<CR><CR>
 nmap <C-\>c :cs find c <C-R>=expand("<cword>")<CR><CR>
 nmap <C-\>t :cs find t <C-R>=expand("<cword>")<CR><CR>
 nmap <C-\>e :cs find e <C-R>=expand("<cword>")<CR><CR>
 nmap <C-\>f :cs find f <C-R>=expand("<cfile>")<CR><CR>
 nmap <C-\>i :cs find i ^<C-R>=expand("<cfile>")<CR>$<CR>
 nmap <C-\>d :cs find d <C-R>=expand("<cword>")<CR><CR>

 autocmd BufNewFile *.h,*.hpp exec ":call SetTitle()" 
  
 "定义函数SetTitle，自动插入文件头 
 func SetTitle()
	 if expand("%:e") == 'hpp' 
		 call append(line(".")+0, "#ifndef ".toupper(expand("%:t:r"))."_HPP") 
		 call append(line(".")+1, "#define ".toupper(expand("%:t:r"))."_HPP") 
		 call append(line(".")+2, "#ifdef __cplusplus") 
		 call append(line(".")+3, "extern \"C\"") 
		 call append(line(".")+4, "{") 
		 call append(line(".")+5, "#endif") 
		 call append(line(".")+6, "") 
		 call append(line(".")+7, "#ifdef __cplusplus") 
		 call append(line(".")+8, "}") 
		 call append(line(".")+9, "#endif") 
		 call append(line(".")+10, "#endif //".toupper(expand("%:t:r"))."_HPP") 
	 elseif expand("%:e") == 'h' 
		 call append(line(".")+0, "#ifndef ".toupper(expand("%:t:r"))."_H") 
		 call append(line(".")+1, "#define ".toupper(expand("%:t:r"))."_H") 
		 call append(line(".")+2, "") 
		 call append(line(".")+3, "#endif //".toupper(expand("%:t:r"))."_H") 
	 endif
 endfunc

"新建文件后，自动定位到文件第10行
autocmd BufNewFile * normal 10gg

set termencoding=utf-8
set encoding=utf8
set fileencodings=utf8,ucs-bom,gbk,cp936,gb2312,gb18030

