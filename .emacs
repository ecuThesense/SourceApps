;;; -*- lexical-binding: t -*-
(require 'package)
(setq package-archives '(("nongnu" . "https://elpa.nongnu.org/packages")
                         ("gnu"   . "https://elpa.gnu.org/packages/")))
(setq use-package-always-ensure t)
(setq inhibit-startup-screen t)
;;(unless package-archive-contents
;;  (package-refresh-contents))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(dracula))
 '(custom-safe-themes
   '("9c6aa7eb1bde73ba1142041e628827492bd05678df4d9097cda21b1ebcb8f8b9"
     "1711947b59ea934e396f616b81f8be8ab98e7d57ecab649a97632339db3a3d19"
     "2fdd3168528b45208de7fe80f94281424a5484e79ba3135db5b412803ba578ca"
     default))
 '(display-battery-mode t)
 '(display-line-numbers-type 'relative)
 '(display-time-mode t)
 '(elfeed-feeds
   '())
 '(package-selected-packages '(company dracula-theme eglot elfeed elfeed-web vertico))
 '(save-place-mode t)
 '(scroll-bar-mode nil)
 '(size-indication-mode t)
 '(tool-bar-mode nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "DejaVu Sans Mono" :foundry "PfEd" :slant normal :weight regular :height 158 :width normal)))))

(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(use-package vertico :init (vertico-mode 1))
(use-package company :init (global-company-mode 1))
;;(use-package marginalia :init (marginalia-mode 1))
;;(use-package orderless
  ;;:custom
  ;; (orderless-style-dispatchers '(orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split)
  ;;(completion-styles '(orderless basic))
  ;;(completion-category-overrides '((file (styles partial-completion))))
  ;;(completion-category-defaults nil))
(use-package consult
  :bind (("C-s" . consult-line)
         ("C-x b" . consult-buffer)))
;;(use-package corfu
;;  :init (global-corfu-mode 1)
;;  :custom (corfu-auto t)
;;  :custom (corfu-auto-delay 0.2))

(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
