;;; missing-parts.el --- Small parts that packages expect -*- lexical-binding: t; -*-
;;; Commentary:
;; AUCTeX and lsp-mode use these parts of GNU Emacs, which romacs left out.
;;; Code:

(defvar Info-file-list-for-emacs nil)

;; Copied from ispell.el of GNU Emacs.
(defvar ispell-tex-skip-alists
  '((;;("%\\[" . "%\\]") ; AMStex block comment...
     ;; All the standard LaTeX keywords from L. Lamport's guide:
     ;; \cite, \hspace, \hspace*, \hyphenation, \include, \includeonly, \input,
     ;; \label, \nocite, \rule (in ispell - rest included here)
     ("\\\\addcontentsline"              ispell-tex-arg-end 2)
     ("\\\\add\\(tocontents\\|vspace\\)" ispell-tex-arg-end)
     ("\\\\\\([aA]lph\\|arabic\\)"	 ispell-tex-arg-end)
     ;;("\\\\author"			 ispell-tex-arg-end)
     ("\\\\cref"			 ispell-tex-arg-end)
     ("\\\\bibliographystyle"		 ispell-tex-arg-end)
     ("\\\\makebox"			 ispell-tex-arg-end 0)
     ("\\\\e?psfig"			 ispell-tex-arg-end)
     ("\\\\document\\(class\\|style\\)" . "\\\\begin[ \t\n]*{document}"))
    (;; delimited with \begin.  In ispell: displaymath, eqnarray, eqnarray*,
     ;; equation, minipage, picture, tabular, tabular* (ispell)
     ("\\(figure\\|table\\)\\*?"	 ispell-tex-arg-end 0)
     ("list"				 ispell-tex-arg-end 2)
     ("program"      . "\\\\end[ \t]*{program}")
     ("verbatim\\*?" . "\\\\end[ \t]*{verbatim\\*?}")))
  "Lists of regions to be skipped in TeX mode.
First list is used raw.
Second list has key placed inside \\begin{}.

Delete or add any regions you want to be automatically selected
for skipping in latex mode.")

;; lsp-mode makes two locks for threads when it loads, but it uses them only in a
;; special build of Emacs. romacs has no threads, so placeholders are enough.
(unless (fboundp 'make-mutex)
  (defun make-mutex (&optional _name) "Return a placeholder." 'no-mutex))
(unless (fboundp 'make-condition-variable)
  (defun make-condition-variable (_mutex &optional _name)
    "Return a placeholder." 'no-condition-variable))

;; romacs has a shorter TRAMP than GNU Emacs. jupyter expects these names from it.
(defvar tramp-methods nil "Placeholder. romacs does not use this list.")
(defvar tramp-default-host-alist nil "Placeholder. romacs does not use this list.")
(unless (fboundp 'tramp-register-foreign-file-name-handler)
  (defun tramp-register-foreign-file-name-handler (&rest _) "Do nothing." nil))

(provide 'missing-parts)
;;; missing-parts.el ends here
