
(scroll-bar-mode -1)        ; Disable visible scrollbar
(tool-bar-mode -1)          ; Disable the toolbar
(tooltip-mode -1)           ; Disable tooltips
; (set-fringe-mode 10)        ; Give some breathing room
(menu-bar-mode -1)            ; Disable the menu bar

(set-face-attribute 'default nil :font "IBM Plex Mono" :weight 'medium :height 180)

;; 设置中文字体（优先级更高）
;; 需要先安装字体 brew install --cask font-lxgw-wenkai
(dolist (charset '(han cjk-misc bopomofo))
  (set-fontset-font t charset
                    (font-spec :family "LXGW WenKai")))


(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :custom ((doom-modeline-height 15)))


(use-package all-the-icons)
(use-package nerd-icons
  ;; :custom
  ;; The Nerd Font you want to use in GUI
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  ;; (nerd-icons-font-family "Symbols Nerd Font Mono")
  )

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

; (defun my/apply-theme (appearance)
;   "Load theme, taking current system APPEARANCE into consideration."
;   (mapc #'disable-theme custom-enabled-themes)
;   (pcase appearance
;     ('light (load-theme 'doom-one-light t))
;     ('dark (load-theme 'doom-one t))))

(load-theme 'doom-one t)
; (add-hook 'ns-system-appearance-change-functions #'my/apply-theme)

;; (add-to-list 'default-frame-alist '(undecorated . t))
(add-to-list 'default-frame-alist '(undecorated-round . t))
(set-frame-parameter (selected-frame) 'alpha '(98 . 95))


(modify-all-frames-parameters '((internal-border-width . 36)))

(window-divider-mode 1)


(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

(defun my/frame-recenter (&optional frame)
  "Center FRAME on the screen.
FRAME can be a frame name, a terminal name, or a frame.
If FRAME is omitted or nil, use currently selected frame."
  (interactive)
  (unless (eq 'maximised (frame-parameter nil 'fullscreen))
    (modify-frame-parameters
     frame '((user-position . t) (top . 0.5) (left . 0.5)))))



(setq frame-resize-pixelwise t)
(set-frame-size (selected-frame) 1320 860 t)

(my/frame-recenter)
