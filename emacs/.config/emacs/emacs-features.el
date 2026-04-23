;; Display line numbers in every buffer
(global-display-line-numbers-mode 1)

;; Disable line numbers for some modes
(dolist (mode '(org-mode-hook
                term-mode-hook
                shell-mode-hook
                treemacs-mode-hook
                eshell-mode-hook))
  (add-hook mode (lambda () (display-line-numbers-mode 0))))

;; Hightlight the line for cursor
(hl-line-mode 1)

;; rencent opened file mode
(use-package recentf
  :init
  (setq
    recentf-save-file "~/.cache/emacs/recentf"
    recentf-max-saved-items 250
    recentf-max-menu-items 50
    )
  (recentf-mode 1)
  (run-at-time nil 600 'recentf-save-list)
)

;; Save what you enter intovminibuffer prompts
(setq history-length 25)
(savehist-mode 1)

;; Remember and restore the last cursor location of opened files
(save-place-mode 1)

;; Move customization variables to a separate file and load it
(setq custom-file (locate-user-emacs-file "custom-vars.el"))
(load custom-file 'noerror 'nomessage)

(global-set-key (kbd "<escape>") 'keyboard-escape-quit)
