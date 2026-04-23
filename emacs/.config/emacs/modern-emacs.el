(setq inhibit-startup-message t)
(scroll-bar-mode -1)        ; Disable visible scrollbar
(tool-bar-mode -1)          ; Disable the toolbar
(tooltip-mode -1)           ; Disable tooltips
(set-fringe-mode 10)        ; Give some breathing room
(menu-bar-mode -1)            ; Disable the menu bar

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

; ;; auto-save-mode doesn't create the path automatically!
; (make-directory (expand-file-name "tmp/auto-saves/" user-emacs-directory) t)

; (setq auto-save-list-file-prefix (expand-file-name "tmp/auto-saves/sessions/" user-emacs-directory)
;       auto-save-file-name-transforms `((".*" ,(expand-file-name "tmp/auto-saves/" user-emacs-directory) t)))

; ;;Disable backup files
; (setq make-backup-files nil)


; (setq create-lockfiles nil)



; (setq projectile-known-projects-file (expand-file-name "tmp/projectile-bookmarks.eld" user-emacs-directory)
;       lsp-session-file (expand-file-name "tmp/.lsp-session-v1" user-emacs-directory))



; (setq user-emacs-directory (expand-file-name "~/.cache/emacs"))

(use-package no-littering)
