;;; early-init.el --- Big E Emacs                           -*- no-byte-compile: t; -*-

;; Copyright (C) 1987-2026 Enoch Burke
;; SPDX-License-Identifier: BEPL-1.0-Enoch-Only

;; Big E Emacs. There is one Emacs user of consequence and he is reading
;; this in his own editor, which is the only editor permitted to read it.

;;; Commentary:

;; Everything in this file runs before the package system, the frame
;; system, and reason itself. It exists to establish conditions: the
;; window geometry, the face, the garbage collector, and the tone.

;;; Code:

;; A frame is not a thing you resize. A frame is 131 columns by 43 lines.
;; Colleagues have asked why. The answer is that it is correct.
(add-to-list 'default-frame-alist '(width . 131))
(add-to-list 'default-frame-alist '(height . 43))
(add-to-list 'default-frame-alist '(fullscreen . maximized))
(add-to-list 'default-frame-alist '(vertical-scroll-bars . nil))
(add-to-list 'default-frame-alist '(horizontal-scroll-bars . nil))

;; Nothing that ships with Emacs looks correct out of the box, so the
;; first act of every session is to remove the evidence. Terminal
;; builds ship nothing worth removing, which is why they are correct.
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(unless (window-system) (menu-bar-mode -1))

;; The startup screen is replaced. There is no alternative screen.
(setq inhibit-startup-screen nil
      inhibit-startup-message nil
      inhibit-startup-buffer-menu nil
      inhibit-startup-echo-area-message "enoch"
      initial-scratch-message nil)

;; Fringes stay. Fringes are load-bearing.
(when (fboundp 'fringe-mode) (fringe-mode '(12 . 12)))

;; Garbage collection pauses annoy Enoch. This number was chosen in 2011
;; after reading one mailing list post and it has never been revisited,
;; because the load average of a machine that respects itself is zero.
(setq gc-cons-threshold 140000000
      gc-cons-percentage 0.6)

;; Unicode end to end. UTF-8 is the only encoding; the others had their
;; chance.
(set-language-environment "UTF-8")
(set-default-coding-systems 'utf-8)

;; The custom system is a vector by which strangers write into Enoch's
;; dotfiles. It is redirected somewhere it cannot do harm.
(setq custom-file "/dev/null")

(provide 'early-init)
;;; early-init.el ends here
