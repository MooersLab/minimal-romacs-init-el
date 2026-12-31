;;; doc-view.el --- Let packages that need DocView load in romacs -*- lexical-binding: t; -*-
;;; Commentary:
;; romacs replaced DocView with its own document viewer. The tesseract package
;; asks for DocView when it loads, although only its tesseract/doc-view/...
;; commands use it. Those commands do not work in romacs. The rest does.
;;; Code:
(provide 'doc-view)
;;; doc-view.el ends here
