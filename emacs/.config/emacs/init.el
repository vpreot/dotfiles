;; Add homebrew folder to exec-path
(add-to-list 'exec-path "/opt/homebrew/bin")
(setenv "PATH" (concat "/opt/homebrew/bin:" (getenv "PATH")))
;; Add GHCup folder to exec-path
(add-to-list 'exec-path "~/.ghcup/bin")
(setenv "PATH" (concat "~/.ghcup/bin" (getenv "PATH")))
;; Add Lean 4 mode to load path
(add-to-list 'load-path "~/dotfiles/emacs/.config/emacs/lean4-mode")
;; Specify required packages
(setq required-packages '(monokai-theme markdown-mode lsp-mode haskell-mode dash lsp-mode magit-section))

;; Load melpa

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Comment/uncomment this line to enable MELPA Stable if desired.  See `package-archive-priorities`
;; and `package-pinned-packages`. Most users will not need or want to do this.
;;(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)

(add-to-list 'package-archives
             '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(dash haskell-mode jupyter jupyter-ascending lsp-haskell lsp-mode
	  magit-section markdown-mode monokai-theme)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;; Fetch the list of packages available
(unless package-archive-contents
  (package-refresh-contents))

;; Install the missing packages
(dolist (package required-packages)
  (unless (package-installed-p package)
    (package-install package)))

;; Load monokai theme
(load-theme 'monokai t)

;; Load lsp-haskell on switch to haskell-mode
(add-hook 'haskell-mode-hook #'lsp)
(add-hook 'haskell-literate-mode-hook #'lsp)

;; Load Lean4-Mode on startup
(require 'lean4-mode)

;; Create temporary backup files in the filesystem's TEMP folder
(setq backup-directory-alist
      `((".*" . ,temporary-file-directory)))
(setq auto-save-file-name-transforms
      `((".*" ,temporary-file-directory t)))

;; User-defined functions and commands
(defun numar-saptamana ()
  "Calculeaza numarul saptamanii, pornind de la inceputul semestrului."
  (let ((inceput-sem "2026-02-23"))
    (let ((nr-sapt-inceput (string-to-number (format-time-string "%W" (date-to-time inceput-sem) "Europe/Bucharest")))
      (nr-sapt-actual  (string-to-number (format-time-string "%W" (current-time) "Europe/Bucharest"))))
    (+ 1 (- nr-sapt-actual nr-sapt-inceput)))))

(defun paritate-saptamana ()
  "Afiseaza un mesaj ajutator pentru a afla paritatea saptamanii, in raport cu inceputul semestrului."
  (interactive)
  (if (eq (% (numar-saptamana) 2) 0)
      (message (format "Saptamana %d este para." (numar-saptamana)))
    (message (format "Saptamana %d este impara." (numar-saptamana)))))
