;;; init.el --- Start of Blaine's romacs configuration -*- lexical-binding: t; -*-

;;; Commentary:

;; romacs reads only this file. This file loads the others in this order:
;;
;;   1. base-settings.el       basic settings from minimal-emacs.d (do not edit)
;;   2. post-init.el           your packages and settings (edit this one)
;;   3. private-post-init.el   your local packages (post-init.el loads it)
;;
;; post-init.el also loads custom-vars.el, where M-x customize saves choices.
;; The compat folder holds libraries that romacs left out (see below).
;;
;; How packages are installed:
;;
;;   In an archive (GNU, NonGNU, MELPA)     (use-package NAME :ensure t)
;;   Part of romacs, or a file on this Mac  (use-package NAME :ensure nil)
;;   Only on a site such as GitHub
;;     (use-package NAME :vc (:url "https://github.com/OWNER/REPO" :rev :newest))
;;
;; To update them, run M-x package-upgrade-all for the archive packages and
;; M-x package-vc-upgrade-all for the :vc packages.

;;; Code:

;;; Package archives
;; package.el takes a package from the archive with the highest number.

(require 'package)
(setq package-archives
      '(("melpa"        . "https://melpa.org/packages/")
        ("gnu"          . "https://elpa.gnu.org/packages/")
        ("nongnu"       . "https://elpa.nongnu.org/nongnu/")
        ("melpa-stable" . "https://stable.melpa.org/packages/"))
      package-archive-priorities
      '(("melpa"        . 90)
        ("gnu"          . 70)
        ("nongnu"       . 60)
        ("melpa-stable" . 50)))

(require 'use-package)
(setq use-package-always-ensure t          ; install a package that is missing
      use-package-enable-imenu-support t)  ; list packages in M-x imenu

;;; Settings that were in early-init.el

(set-language-environment "UTF-8")
(setq load-prefer-newer t                          ; ignore an outdated .elc file
      read-process-output-max (* 1024 1024)        ; faster language servers
      ffap-machine-p-known 'reject                 ; do not ping host names
      warning-minimum-level :error
      warning-suppress-types '((defvaralias) (lexical-binding))
      ;; org-mem warns that it is not byte-compiled. romacs compiles in its own way.
      warning-suppress-log-types '((defvaralias) (org-mem))
      ad-redefinition-action 'accept
      inhibit-startup-screen t
      frame-resize-pixelwise t
      frame-title-format "%b - Romacs")
(setq-default bidi-paragraph-direction 'left-to-right)
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;;; Libraries that romacs left out
;; romacs removed some old libraries, such as ido and calc, that several of
;; your packages still load. The compat folder has copies from GNU Emacs. It is
;; last in the search path, so the files of romacs always win.

(add-to-list 'load-path (locate-user-emacs-file "compat") t)
(add-to-list 'load-path (locate-user-emacs-file "compat/calc") t)
(add-to-list 'load-path (locate-user-emacs-file "compat/cedet") t)
(require 'missing-parts)

;;; Load the other files

(setq custom-theme-directory (locate-user-emacs-file "themes/"))

(load (locate-user-emacs-file "base-settings.el") nil t t)
(load (locate-user-emacs-file "post-init.el") nil t t)

;;; init.el ends here
