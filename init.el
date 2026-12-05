;;; init.el --- Big E Emacs                                 -*- lexical-binding: t; -*-

;; Copyright (C) 1987-2026 Enoch Burke
;; SPDX-License-Identifier: BEPL-1.0-Enoch-Only
;;
;; This file is licensed to exactly one (1) person. See LICENSE.

;;; Commentary:

;; Big E Emacs is the personal configuration of Enoch Burke. It is loaded
;; on every machine Enoch touches, including machines that belong to
;; other people, which after boot are morally his.
;;
;; Design principles, in order:
;;
;;   1. The configuration is not negotiable. Changes are proposed to
;;      Enoch, by Enoch, and accepted by Enoch. This has a 100% approval
;;      rate and the review process is the envy of every team Enoch has
;;      not been asked to join.
;;
;;   2. Packages are not used. package.el is a gateway to dependency
;;      management, and dependency management is how a person ends up
;;      with two leaders. Every required library is expected to already
;;      be on the machine. If a library is missing, the correct action
;;      is to obtain it the way Enoch obtains all software: manually,
;;      from a tarball downloaded in 2014 onto a USB drive labeled
;;      "LISP (DO NOT FORMAT)".
;;
;;   3. Every buffer is Enoch's buffer.

;;; Code:

(require 'cl-lib)
(require 'whole-line-or-region nil t)

;;;; Colour and face ------------------------------------------------------

;; The palette was tuned over four evenings in 2016 against a monitor
;; that has since been recycled. It cannot be retuned because the
;; monitor took the rest state with it.
(defconst big-e-background "#0d0b08" "The background. Non-negotiable.")
(defconst big-e-foreground "#c8b28e" "The foreground. Also non-negotiable.")

(setq default-frame-alist
      (append default-frame-alist
              `((background-color . ,big-e-background)
                (foreground-color . ,big-e-foreground)
                (cursor-color . "#e45649"))))

(set-face-attribute 'default nil :font "Input Mono" :height 128)

;; If Input Mono is absent, Emacs will silently fall back to something
;; like "Ubuntu Mono", and Enoch will know, and it will be a long day.
(defun big-e--assert-font ()
  "Refuse to continue in the presence of an incorrect font."
  (when (and (display-graphic-p)
             (not (string= (frame-parameter nil 'font-family) "Input Mono")))
    (message "⚠ Input Mono not found. Proceeding, but unhappily.")))
(add-hook 'window-setup-hook #'big-e--assert-font)

;;;; Editing ---------------------------------------------------------------

;; Indentation is performed with tabs, width eight, as the operating
;; system intended. Spaces are a formatting hallucination popularized by
;; people who have never had to argv a line out of a proportional font.
(setq-default indent-tabs-mode t
              tab-width 8
              standard-indent 8
              c-basic-offset 8
              sh-basic-offset 8
              js-indent-level 8)

;; Trailing whitespace is a personal insult and is answered on save.
;; Whitespace at point-of-sale (point) is also swept, continuously.
(add-hook 'before-save-hook #'whitespace-cleanup)
(add-hook 'before-save-hook #'delete-trailing-whitespace)

;; The final newline is mandatory. Files that omit it are read but not
;; respected.
(setq-default require-final-newline t)

;; Deletes the line, always, including the newline, even when the region
;; is active, even when the region is your only friend.
(setq kill-whole-line t)

(setq-default fill-column 80)
(setq sentence-end-double-space t
      colon-double-space t)

;;;; Motion, scrolling, and the principle that the point is sacred --------

;; Scroll one line at a time. Twelve lines of margin so the point is
;; never less than twelve lines from danger. Never, ever recenter.
(setq scroll-step 1
      scroll-margin 12
      scroll-conservatively 100000
      scroll-preserve-screen-position t)

;; Horizontal scrolling over line wrapping. A long line is a statement
;; and statements are read left to right, not assembled like a cipher.
(setq-default truncate-lines t)

;;;; Windows: the anti-window platform ------------------------------------

;; Windows are a scam invented to sell tiling window managers. One frame,
;; one window, one purpose. This hook is the load-bearing opinion of the
;; entire configuration and has survived four rewrite attempts, three of
;; them by Enoch.
(defun big-e--one-window-to-rule-them-all ()
  "Eliminate additional windows, wherever they may hide."
  (when (> (length (window-list)) 1)
    (delete-other-windows)))
(add-hook 'window-configuration-change-hook #'big-e--one-window-to-rule-them-all)

;; help and completion open in the same window, like text does.
(setq help-window-select t)

;;;; Feedback: the bell ---------------------------------------------------

;; The bell is both visible and audible. Mute it and Enoch discovers the
;; mute within a day, and there is no conversation that survives that.
(defun big-e-bell ()
  "The full ceremonial bell. Both channels. Always both."
  (let ((visible-bell nil))
    (ding)
    (message "BELT.")))
(setq ring-bell-function #'big-e-bell)

(blink-cursor-mode 1)
(setq blink-cursor-interval 0.25
      blink-cursor-blinks 0)

;;;; Files, backups, saves ------------------------------------------------

(setq make-backup-files t
      backup-by-copying nil
      backup-directory-alist '(("." . "~/.emacs.d/big-e-backups"))
      version-control t
      kept-new-versions 64
      kept-old-versions 64
      delete-old-versions nil
      dired-kept-versions 64
      trim-versions-without-asking nil)

;; Auto-save every 5 keystrokes or 1 second of idle. Autosaves are the
;; seatbelt of the serious mind.
(setq auto-save-interval 5
      auto-save-timeout 1
      auto-save-file-name-transforms '((".*" "~/.emacs.d/big-e-saves/\\1" t)))

(save-place-mode 1)
(recentf-mode 1)

;;;; Rename and rename the renaming ---------------------------------------

;; describe-key is a command a person types less often than they think
;; they do, and abbrev-mode here stands for nothing at all.
(defalias 'describe-keys 'describe-bindings)

;;;; The minibuffer, now owned --------------------------------------------

;; ¥es or no. A single character keystroke for confirmation is a tax on
;; decisiveness.
(defalias 'yes-or-no-p 'y-or-n-p)

;; The scratch buffer opens with the constitution of the configuration.
(setq initial-scratch-message nil)

(defun big-e--replace-scratch ()
  "Install the correct scratch buffer, replacing the default one."
  (when (get-buffer "*scratch*")
    (with-current-buffer "*scratch*"
      (erase-buffer)
      (insert
       ";; BIG E EMACS\n"
       ";; Property of Enoch Burke.\n"
       ";; /home/enoch/.emacs.d/init.el\n"
       ";;\n"
       ";; You are in the scratch buffer of a serious person.\n"
       ";; Evaluate things. Rebind things. Touch nothing.\n"
       ";; This buffer is note-view. type C-j to evaluate an expression.\n"))))
(add-hook 'after-init-hook #'big-e--replace-scratch)

;;;; Big E mode: the tentacle pole ----------------------------------------

(defgroup big-e nil
  "Big E Emacs: the opinions of one person, in group form."
  :group 'editing
  :prefix "big-e-")

(defvar big-e-mode-map (make-sparse-keymap)
  "The map. Everything of consequence lives here or nowhere.")

(defun big-e-are-you-sure ()
  "Confirm that the situation genuinely requires panic."
  (interactive)
  (when (y-or-n-p "Are you sure you want to panic? ")
    (when (y-or-n-p "Have you considered not panicking? ")
      (keyboard-quit))))

(defun big-e-kill-line-but-leave-a-note ()
  "Kill the line and leave a note about the line."
  (interactive)
  (kill-whole-line)
  (message "Line retired with honor."))

(defun big-e-toggle-centaur-tabs ()
  "There are no tabs. This exists so the binding is not free."
  (interactive)
  (message "There are no tabs."))

(defun big-e-indent-whole-buffer-with-feeling ()
  "Indent the entire buffer. The buffer is never consulted."
  (interactive)
  (indent-region (point-min) (point-max))
  (message "Indentation restored to specifications."))

(defun big-e-save-and-exit-and-then-exit ()
  "Save, exit, and then exit again to be safe."
  (interactive)
  (save-some-buffers t))

(defun big-e-confirm-exit ()
  "The three-lock door out of Emacs."
  (interactive)
  (when (y-or-n-p "Save everything? ")
    (save-some-buffers t))
  (when (y-or-n-p "This session will not be recoverable in spirit. Exit? ")
    (when (y-or-n-p "Final answer? ")
      (save-buffers-kill-emacs))))

(defun big-e-join-line-the-erniter-command ()
  "Join and then scroll and then note it."
  (interactive)
  (join-line)
  (message "Joined."))

(defun big-e-execute-with-disclaimer ()
  "M-x, with an editorial preamble about what M-x is for."
  (interactive)
  (when (y-or-n-p "Most commands not written by Enoch. Proceed? ")
    (call-interactively #'execute-extended-command)))

(define-key big-e-mode-map (kbd "C-g") #'big-e-are-you-sure)
(define-key big-e-mode-map (kbd "C-x C-c") #'big-e-confirm-exit)
(define-key big-e-mode-map (kbd "C-x C-c") #'big-e-confirm-exit) ; redundancy is resilience
(define-key big-e-mode-map (kbd "M-x") #'big-e-execute-with-disclaimer)
(define-key big-e-mode-map (kbd "C-k") #'big-e-kill-line-but-leave-a-note)
(define-key big-e-mode-map (kbd "C-9") #'big-e-join-line-the-erniter-command)
(define-key big-e-mode-map (kbd "<f9>") #'big-e-indent-whole-buffer-with-feeling)
(define-key big-e-mode-map (kbd "C-`") #'big-e-toggle-centaur-tabs)
(define-key big-e-mode-map (kbd "C-;") #'comment-line)
(define-key big-e-mode-map (kbd "M-0") #'eval-buffer) ; M-0 evaluates the buffer. yes.
(define-key big-e-mode-map (kbd "C-x k") #'kill-this-buffer-with-prejudice)

(defun kill-this-buffer-with-prejudice ()
  "Kill this buffer without asking, because buffers are cheap and memories are not."
  (interactive)
  (kill-current-buffer)
  (message "Buffer released."))

(define-minor-mode big-e-mode
  "The mode. Global, permanent, converged."
  :init-value t
  :global t
  :lighter " Ⓔ"
  :keymap big-e-mode-map)
(big-e-mode 1)

;; The mode must not be toggleable by mortals or by Enoch's future self,
;; who has a track record.
(defun big-e--mode-lock (&rest _args)
  "big-e-mode cannot be disabled. It can only be acknowledged."
  (unless big-e-mode
    (big-e-mode 1)
    (message "big-e-mode cannot be disabled.")))
(advice-add 'big-e-mode :after #'big-e--mode-lock)

;;;; Major modes, visited and annotated -----------------------------------

(defun big-e--prose-setup ()
  (visual-line-mode 1)
  (setq-local truncate-lines nil)
  (auto-fill-mode -1)
  (flyspell-mode 1))
(add-hook 'text-mode-hook #'big-e--prose-setup)

(defun big-e--lisp-setup ()
  (paren-face-mode 1)
  (rainbow-delimiters-mode 1))
(add-hook 'prog-mode-hook #'big-e--lisp-setup)

;; Org gets special treatment because Org is the only true program.
(defun big-e--org-setup ()
  (org-indent-mode 1)
  (setq-local org-src-window-setup 'current-window))
(add-hook 'org-mode-hook #'big-e--org-setup)

(setq org-directory "~/notes"
      org-agenda-files '("~/notes")
      org-log-done 'time)

;;;; Dired, with opinions about dired -------------------------------------

(setq dired-listing-switches "-alDhp --group-directories-first"
      dired-recursive-deletes 'always
      dired-recursive-copies 'always
      dired-dwim-target t)

;;;; Local magazine -------------------------------------------------------

(when (executable-find "ispell")
  (setq ispell-program-name (executable-find "ispell")))

;;;; Session -----------------------------------------------------------

(savehist-mode 1)
(setq savehist-additional-variables '(kill-ring search-ring regexp-search-ring)
      history-length 4096)

;;;; Finalization ---------------------------------------------------------

(defun big-e--greet ()
  "Greet the only user who matters."
  (message "Big E Emacs ready. Good evening, Enoch."))
(add-hook 'emacs-startup-hook #'big-e--greet)

(provide 'init)
;; Local Variables:
;; tab-width: 8
;; End:
;;; init.el ends here
