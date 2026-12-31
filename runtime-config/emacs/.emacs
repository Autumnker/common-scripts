(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(ansi-color-faces-vector
   [default default default italic underline success warning error])
 '(ansi-color-names-vector
   ["#212526" "#ff4b4b" "#b4fa70" "#fce94f" "#729fcf" "#e090d7" "#8cc4ff" "#eeeeec"])
 '(custom-enabled-themes '(manoj-dark))
 '(ispell-dictionary nil)
 '(package-selected-packages
   '(company eglot counsel ivy leader-key cmake-mode use-package)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;;; customize settings
;; MELPA
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; use-package
(eval-when-compile
  (require 'use-package))

;; close auto backup
(setq make-backup-files nil)
;; close auto save buffer file
(setq auto-save-default nil)
;; close menu-bar
(menu-bar-mode -1)
;; display line-numbers
(global-display-line-numbers-mode 1)
;; scroll mode
(setq scroll-step 1)

(setq confirm-kill-emacs #'yes-or-no-p)   ; 在关闭 Emacs 前询问是否确认关闭，防止误触
(electric-pair-mode t)            ; 自动补全括号
(add-hook 'prog-mode-hook #'show-paren-mode) ; 编程模式下，光标在括号上时高亮另一个括号
(column-number-mode t)            ; 在 Mode line 上显示列号
(global-auto-revert-mode t)         ; 当另一程序修改了文件时，让 Emacs 及时刷新 Buffer
(delete-selection-mode t)          ; 选中文本后输入文本会替换文本（更符合我们习惯了的其它编辑器的逻辑）
(setq inhibit-startup-message t)       ; 关闭启动 Emacs 时的欢迎界面
(add-hook 'prog-mode-hook #'hs-minor-mode)  ; 编程模式下，可以折叠代码块
(tool-bar-mode -1)              ; （熟练后可选）关闭 Tool bar
(when (display-graphic-p) (toggle-scroll-bar -1)) ; 图形界面时关闭滚动条

;; (savehist-mode 1)              ; （可选）打开 Buffer 历史记录保存
(setq display-line-numbers-type 'relative)  ; （可选）显示相对行号
;; (add-to-list 'default-frame-alist '(width . 90)) ; （可选）设定启动图形界面时的初始 Frame 宽度（字符数）
;; (add-to-list 'default-frame-alist '(height . 55)) ; （可选）设定启动图形界面时的初始 Frame 高度（字符数）

(global-set-key (kbd "M-w") 'kill-region)       ; 交换 M-w 和 C-w，M-w 为剪切
(global-set-key (kbd "C-w") 'kill-ring-save)      ; 交换 M-w 和 C-w，C-w 为复制
(global-set-key (kbd "C-a") 'back-to-indentation)   ; 交换 C-a 和 M-m，C-a 为到缩进后的行首
(global-set-key (kbd "M-m") 'move-beginning-of-line)  ; 交换 C-a 和 M-m，M-m 为到真正的行首
(global-set-key (kbd "C-c '") 'comment-or-uncomment-region) ; 为选中的代码加注释/去注释
(global-set-key (kbd "C-c d") #'flymake-show-buffer-diagnostics) ; 查看flymake诊断列表
(global-set-key (kbd "C-c e") #'eldoc-mode) ; 开关底部函数原型提示

;; 自定义函数
;; Faster move cursor
(defun next-ten-lines()
 "Move cursor to next 10 lines."
 (interactive)
 (next-line 10))

(defun previous-ten-lines()
 "Move cursor to previous 10 lines."
 (interactive)
 (previous-line 10))
;; 绑定到快捷键
(global-set-key (kbd "M-n") 'next-ten-lines)      ; 光标向下移动 10 行
(global-set-key (kbd "M-p") 'previous-ten-lines)    ; 光标向上移动 10 行

;;; 插件
(use-package counsel
 :ensure t)

(use-package ivy
 :ensure t
 :init
 (ivy-mode 1)
 (counsel-mode 1)
 :config
 (setq ivy-use-virtual-buffers t)
 (setq search-default-mode #'char-fold-to-regexp)
 (setq ivy-count-format "(%d/%d) ")
 :bind
 (("C-s" . 'swiper)
  ("C-x b" . 'ivy-switch-buffer)
  ("C-c v" . 'ivy-push-view)
  ("C-c s" . 'ivy-switch-view)
  ("C-c V" . 'ivy-pop-view)
  ("C-x C-@" . 'counsel-mark-ring); 在某些终端上 C-x C-SPC 会被映射为 C-x C-@，比如在 macOS 上，所以要手动设置
  ("C-x C-SPC" . 'counsel-mark-ring)
  :map minibuffer-local-map
  ("C-r" . counsel-minibuffer-history)))

(use-package cmake-mode
  :ensure t
  :mode (("CMakeLists\\.txt\\'" . cmake-mode)
	 ("\\.cmake\\'" . cmake-mode)))

(use-package eglot
  :ensure t
  :hook ((c-mode . eglot-ensure)
         (c++-mode . eglot-ensure)
         (python-mode . eglot-ensure))
  :config
  ;; clangd 启动参数：查询系统 gcc 头文件路径
  (add-to-list 'eglot-server-programs
               '((c-mode c++-mode) . ("clangd" "--query-driver=/usr/bin/gcc")))
  ;; 仅给 C 模式传 C11 fallback
  (add-to-list 'eglot-server-programs
               '((c-mode) . ("clangd" "--query-driver=/usr/bin/gcc"
			     :initializationOptions (:fallbackFlags ["-std=c11"])))
               t)
  ;; Python: 全局配置 pylsp，开启 jedi 补全的参数提示和模糊匹配
  (setq-default eglot-workspace-configuration
                '(:pylsp (:plugins (:jedi_completion (:include_params t
								      :fuzzy t))))))
(with-eval-after-load 'eglot
  (define-key eglot-mode-map (kbd "C-c f") #'eglot-format))

(use-package company
  :ensure t
  :hook (after-init . global-company-mode))
