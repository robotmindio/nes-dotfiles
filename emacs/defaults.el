;;; defaults.el --- Shared Nes editor defaults  -*- lexical-binding: t; -*-

(setq inhibit-startup-message t
      ring-bell-function #'ignore)

(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

(column-number-mode 1)
(show-paren-mode 1)
(global-auto-revert-mode 1)

;;; defaults.el ends here
