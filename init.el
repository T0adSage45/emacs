
(package-initialize)

(load "~/.config/emacs/.emacs.local/rc.el")
(rc/require-theme 'gruber-darker)

(defun rc/get-default-font () "Iosevka-20")
(add-to-list 'default-frame-alist `(font . ,(rc/get-default-font)))

(setq custom-file "~/.config/emacs/emacs-custom.el")
(setq ring-bell-function 'ignore)
(setq inhibit-splash-screen t)
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(show-paren-mode 1)

(global-auto-revert-mode 1)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(require 'powerline)
(powerline-default-theme)

(custom-set-faces
 '(powerline-active1 ((t (:background "#2563eb" :foreground "#ffffff" :weight bold))))
 '(powerline-active2 ((t (:background "#7c3aed" :foreground "#ffffff" :weight bold))))
 '(powerline-inactive1 ((t (:background "#374151" :foreground "#d1d5db"))))
 '(powerline-inactive2 ((t (:background "#1f2937" :foreground "#9ca3af")))))


(require 'evil)
(evil-mode 1)

(rc/require 'smex 'ido-completing-read+)
(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

(rc/require 'ido-completing-read+)
(require 'ido-completing-read+)
(ido-mode 1)
(ido-everywhere 1)
(ido-ubiquitous-mode 1)

(rc/require 'yasnippet)
(require 'yasnippet)
(setq yas/triggers-in-field nil)
(setq yas-snippet-dirs '("~/.config/emacs/.emacs.snippets/"))
(yas-global-mode 1)


(load "~/.config/emacs/.emacs.local/nasm/nasmtok.el")
(load "~/.config/emacs/.emacs.local/nasm/nasm.el")
(require 'nasm-mode)
(add-to-list 'auto-mode-alist '("\\.\\(asm\\|s\\|S\\)$" . nasm-mode))
(add-to-list 'auto-mode-alist '("\\.\\(inc\\|s\\|S\\)$" . nasm-mode))


(load "~/.config/emacs/.emacs.local/simpc-mode/simpc-mode.el")
(require 'simpc-mode)
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))

