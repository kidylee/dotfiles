;; If you are a user of modern editors (e.g., VS Code, Zed, etc.), some Emacs concepts may initially appear unnecessary or cumbersome.
;; This file aims to reduce the cognitive overhead involved in transitioning from modern editors to Emacs, and to facilitate a smoother migration experience.

;; diable startup tutorial
(setq inhibit-startup-message t)


;; Remember and restore the last cursor location of opened files
(save-place-mode 1)

;; Move customization variables to a separate file and load it
(setq custom-file (locate-user-emacs-file "custom-vars.el"))
(load custom-file 'noerror 'nomessage)

;; Don't pop up UI dialogs when prompting
(setq use-dialog-box nil)

;; Revert buffers when the underlying file has changed
(global-auto-revert-mode 1)

;; Revert Dired and other buffers
(setq global-auto-revert-non-file-buffers t)

;; type-to-replace behavior
(delete-selection-mode 1)

;;auto save actual file, instead of #files#, available in Emacs 26+
(setq auto-save-visited-interval 10)
(auto-save-visited-mode 1)


;; clean up files, emacs save file
(use-package no-littering)

;; no-littering doesn't set this by default so we must place
;; auto save files in the same path as it uses for sessions
(setq auto-save-file-name-transforms
      `((".*" ,(no-littering-expand-var-file-name "auto-save/") t)))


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
