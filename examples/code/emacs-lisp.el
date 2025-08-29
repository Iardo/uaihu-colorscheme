;;; example.el --- Example package  -*- lexical-binding: t; -*-

;; Author: Author Name
;; Version: 1.0

;;; Commentary:
;; Block of comments.

;;; Code:
(require 'cl-lib)
(eval-when-compile (require 'subr-x))

(defgroup example nil "Example group." :group 'tools :prefix "example-")

(defcustom example-max-count 10
  "Maximum count."
  :type 'integer
  :group 'example)

(defvar example--counter 0 "Internal counter.")
(defconst example-greeting "Hello, \"world\"\n")

(defface example-face '((t :foreground "#3498db" :weight bold)) "Face.")

(cl-defstruct example-person name (age 0))

(defun example-square (value)
  "Square VALUE."
  (* value value))

(defun example-process (items &optional verbose)
  "Process ITEMS, printing when VERBOSE."
  (let* ((evens (cl-remove-if-not #'cl-evenp items))
         (total (apply #'+ (mapcar #'example-square evens)))
         (letter ?a)
         (ratio 3.14e-2)
         (hex #xFF)
         (alist '((key . "value") (other . 2.5)))
         (plist '(:name "Ada" :age 36)))
    (when (and verbose (> total 10))
      (message "Big: %d %s" total (plist-get plist :name)))
    (cond ((null items) nil)
          ((= (length items) 1) (list 'single))
          (t (list total letter ratio hex alist)))))

(defmacro example-unless-zero (value &rest body)
  `(unless (zerop ,value) ,@body))

(define-minor-mode example-mode
  "Toggle Example mode."
  :lighter " Ex"
  :keymap (let ((map (make-sparse-keymap)))
            (define-key map (kbd "C-c e") #'example-run)
            map))

(defun example-run ()
  (interactive)
  (condition-case err
      (dolist (item '(1 2 3))
        (when (> item 1) (push item example--counter)))
    (error (message "Error: %s" (error-message-string err)))))

(add-hook 'prog-mode-hook #'example-mode)
(setq example-max-count 20)
(provide 'example)
;;; example.el ends here
