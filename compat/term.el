;;; term.el --- Let packages that need term.el load in romacs -*- lexical-binding: t; -*-
;;; Commentary:
;; romacs replaced term.el with its own terminal, and it already has the
;; commands M-x term and M-x ansi-term. The eat package only checks that
;; term.el exists, so this file is almost empty.
;;; Code:
(require 'ansi-color)
(require 'romacs-term-compat)
(provide 'term)
;;; term.el ends here
