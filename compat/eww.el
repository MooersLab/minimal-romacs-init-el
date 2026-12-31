;;; eww.el --- Let packages that need EWW load in romacs -*- lexical-binding: t; -*-
;;; Commentary:
;; romacs replaced EWW with its own browser. Elfeed and gptel-agent still call
;; some EWW functions. This file loads them from the GNU copy, and then gives
;; the commands M-x eww and eww-open-file back to the romacs browser.
;;; Code:
(load "gnu-eww" nil t)
(load "romacs-browser-eww" nil t)
(provide 'eww)
;;; eww.el ends here
