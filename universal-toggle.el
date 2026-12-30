;;; universal-toggle.el --- Toggleable universal arguments -*- lexical-binding: t; -*-

;; Copyright (C) 2026-2027

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Maintainer: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 19, 2026
;; Version: 0.1.0
;; Keywords: convenience mode
;; URL: http://github.com/bormoge/universal-toggle
;; Package-Requires: ((emacs "24.4"))
;; SPDX-License-Identifier: GPL-3.0-or-later

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;
;; Toggleable universal arguments.
;;
;; This package provides `universal-toggle-mode', a minor mode
;; that allows the user to toggle / replace the following
;; `self-insert-command' keybinds:
;;
;; * Numbers 0 - 9 -> `digit-argument'
;; * Minus hyphen -> `negative-argument'
;; * Plus sign -> `universal-argument'.
;;
;; Note that `universal-toggle-mode' tries to partially simulate
;; the behavior of `special-mode', but universally.
;;
;; If `universal-toggle-enable-pcpa' is non-nil, `global-universal-toggle-mode'
;; allows the user to predefine `current-prefix-arg' for interactive functions
;; on an individual basis by setting the variable `universal-toggle-pcpa-alist'.
;;
;; Terminology:
;; * pcpa: predefined `current-prefix-arg'
;;
;;; Code:



;; Load necessary libraries

(require 'cl-lib)
(require 'nadvice)



;; Define library group

(defgroup universal-toggle nil
  "Toggleable universal arguments."
  :prefix "universal-toggle-"
  :group 'convenience)



;; Customizable variables

(defcustom universal-toggle-enable-pcpa nil
  "If non-nil, use a predefined `current-prefix-arg' value for some functions.

This variable allows `global-universal-toggle-mode' to use default, predefined
`current-prefix-arg' values for functions defined in
`universal-toggle-pcpa-alist'.

This variable is only relevant when `global-universal-toggle-mode' is enabled."
  :group 'universal-toggle
  :type 'boolean)

(defcustom universal-toggle-pcpa-alist nil
  "Alist that defines pairs (FUNCTION . INTEGER).

When `universal-toggle-pcpa-function' is called INTEGER is assigned to
`current-prefix-arg', which will then be used when FUNCTION is called
interactively.

A FUNCTION must be an `interactive' function; an INTEGER must be a positive
number, negative number, or the number zero.

An example of how to format this alist is ((next-line . 4) (previous-line . 8))
where:

* `next-line' and `previous-line' are the names of interactive functions.
* 4 and 8 are predefined `current-prefix-arg' values.

This variable is only relevant when `global-universal-toggle-mode' is enabled."
  :group 'universal-toggle
  :type 'alist)

(defcustom universal-toggle-get-cpa-method 'override
  "Method used by `universal-toggle--get-pcpa'.

This variable can have the following values:

* ignore: ignore `current-prefix-arg' assigned by `universal-argument'.
* override: override predefined `current-prefix-arg' with `universal-argument'.
* add: add predefined cpa and `universal-argument' cpa.
* multiply: multiply predefined cpa and `universal-argument' cpa.
* subtract: subtract predefined cpa and `universal-argument' cpa.
* inverse-subtract: subtract `universal-argument' cpa and predefined cpa.
* divide: divide predefined cpa and `universal-argument' cpa.
* inverse-divide: divide `universal-argument' cpa and predefined cpa.
* default: ignore predefined `current-prefix-arg'.

This variable is only relevant when `global-universal-toggle-mode' is enabled."
  :group 'universal-toggle
  :type '(choice
          (const :tag "Ignore" ignore)
	  (const :tag "Override" override)
	  (const :tag "Add" add)
	  (const :tag "Multiply" multiply)
	  (const :tag "Subtract" subtract)
	  (const :tag "Inverse subtract" inverse-subtract)
	  (const :tag "Divide" divide)
	  (const :tag "Inverse divide" inverse-divide)))

(defcustom universal-toggle-apply-pcpa-function #'universal-toggle--apply-pcpa
  "Function called by advices defined by `universal-toggle--add-advices'.

This variable is also used to remove the aforementioned advices.
See `universal-toggle--add-remove'.

Note that any function assigned to this variable needs to receive the original
function as an argument.

This variable is only relevant when `global-universal-toggle-mode' is enabled."
  :group 'universal-toggle
  :type 'function)

(defcustom universal-toggle-get-cpa-function #'universal-toggle--get-pcpa
  "Function to get a value to assign to `current-prefix-arg'.

Note that any function assigned to this variable needs to receive two arguments,
those being the original function and the `current-prefix-arg', and return an
integer.

This variable is only relevant when `global-universal-toggle-mode' is enabled."
  :group 'universal-toggle
  :type 'function)

(defcustom universal-toggle-advice-depth 100
  "Priority of advices created by `universal-toggle--add-advices'.

The higher the number, the lower the priority of the advices.

This variable is only relevant when `global-universal-toggle-mode' is enabled."
  :group 'universal-toggle
  :type 'integer)



;; Non-customizable variables

(defvar universal-toggle-mode-map
  (let ((map (make-sparse-keymap)))
    (cl-loop for key in '([?\C-u] [?+] [kp-add])
             do (define-key map key 'universal-argument))
    (cl-loop for key in '([?-] [kp-subtract])
             do (define-key map key 'negative-argument))
    (cl-loop for key in '([?0] [?1] [?2] [?3] [?4] [?5] [?6] [?7] [?8] [?9]
                          [kp-0] [kp-1] [kp-2] [kp-3] [kp-4] [kp-5] [kp-6] [kp-7] [kp-8] [kp-9])
             do (define-key map key 'digit-argument))
    map)
  "Keymap for `universal-toggle-mode'.")

(defvar universal-toggle--toggle-self-insert-commands -1
  "Variable used internally to identify the state of `universal-toggle-mode-map'.
See also `universal-toggle-set-key-bindings'.")

(defvar universal-toggle--pcpa-alist-snapshot nil
  "Snapshot of `universal-toggle-pcpa-alist'.")



;; Public functions

(defun universal-toggle-set-key-bindings (&optional toggle-value)
  "Toggle between `self-insert-command' and the `universal-argument' functions.

Set TOGGLE-VALUE to choose between key-bindings.
* A positive number TOGGLE-VALUE sets the key-bindings to `universal-argument',
`negative-argument', and `digit-argument'.
* A negative number TOGGLE-VALUE sets the key-bindings to `self-insert-command'."
  (interactive "P")
  (let ((toggle-value
         (if toggle-value
             (prefix-numeric-value toggle-value)
           universal-toggle--toggle-self-insert-commands)))
    (if (plusp toggle-value)
        (progn
          (cl-loop for key in '([?\C-u] [?+] [kp-add])
                   do (define-key universal-toggle-mode-map key 'universal-argument))
          (cl-loop for key in '([?-] [kp-subtract])
                   do (define-key universal-toggle-mode-map key 'negative-argument))
          (cl-loop for key in '([?0] [?1] [?2] [?3] [?4] [?5] [?6] [?7] [?8] [?9]
                                [kp-0] [kp-1] [kp-2] [kp-3] [kp-4] [kp-5] [kp-6] [kp-7] [kp-8] [kp-9])
                   do (define-key universal-toggle-mode-map key 'digit-argument)))
      (progn
        (cl-loop for key in '([?+] [kp-add])
                 do (define-key universal-toggle-mode-map key 'self-insert-command))
        (cl-loop for key in '([?-] [kp-subtract])
                 do (define-key universal-toggle-mode-map key 'self-insert-command))
        (cl-loop for key in '([?0] [?1] [?2] [?3] [?4] [?5] [?6] [?7] [?8] [?9]
                              [kp-0] [kp-1] [kp-2] [kp-3] [kp-4] [kp-5] [kp-6] [kp-7] [kp-8] [kp-9])
                 do (define-key universal-toggle-mode-map key 'self-insert-command))))
    (setq universal-toggle--toggle-self-insert-commands (- toggle-value))))



;; Private functions

(defun universal-toggle--assoc-pcpa-alist (original-func)
  "Return the INTEGER corresponding to the ORIGINAL-FUNC.

This function fetches `universal-toggle-pcpa-alist',
checks the first pair (ORIGINAL-FUNC . INTEGER) and returns the INTEGER."
  (round (cdr (cl-assoc original-func universal-toggle--pcpa-alist-snapshot))))

(defun universal-toggle--get-pcpa (original-func prefix)
  "Return the predefined `current-prefix-arg' or PREFIX for ORIGINAL-FUNC.

Predefined `current-prefix-arg' is the default value found in
`universal-toggle-pcpa-alist'.
PREFIX is the value given through `universal-argument'.

The behavior of this function depends on the value of
`universal-toggle-get-cpa-method'."
  (let* ((original-func (intern-soft (if (subrp original-func) (subr-name original-func) original-func)))
         (prefix (if (listp prefix) (car prefix) prefix))
         ;; (prefix (prefix-numeric-value prefix))
         (pcpa (universal-toggle--assoc-pcpa-alist original-func))
         (final-pcpa (cl-case universal-toggle-get-cpa-method
                       (ignore pcpa)
                       (override (if prefix prefix pcpa))
                       (add (if prefix (+ pcpa prefix) pcpa))
                       (multiply (if prefix (* pcpa prefix) pcpa))
                       (subtract (if prefix (- pcpa prefix) pcpa))
                       (inverse-subtract (if prefix (- prefix pcpa) pcpa))
                       (divide (if prefix (/ pcpa prefix) pcpa))
                       (inverse-divide (if prefix (/ prefix pcpa) pcpa))
                       (otherwise prefix))))
    (round final-pcpa)))

(defun universal-toggle--apply-pcpa (original-func &rest args)
  "Function that interactively calls another function ORIGINAL-FUNC (&rest ARGS).

This function is only called if a pair (ORIGINAL-FUNC . INTEGER) is found in
`universal-toggle-pcpa-alist'."
  (let ((current-prefix-arg (funcall universal-toggle-get-cpa-function original-func current-prefix-arg)))
    (call-interactively original-func)))

(defun universal-toggle--add-advices ()
  "`advice-add' functions defined in `universal-toggle-pcpa-alist'.

See also `universal-toggle-apply-pcpa-function'."
  (cl-loop for function in (mapcar 'car universal-toggle--pcpa-alist-snapshot)
           do (advice-add function :around universal-toggle-apply-pcpa-function
                          `((depth . ,universal-toggle-advice-depth)))))

(defun universal-toggle--remove-advices ()
  "`advice-remove' functions defined in `universal-toggle-pcpa-alist'.

See also `universal-toggle-apply-pcpa-function'."
  (cl-loop for function in (mapcar 'car universal-toggle--pcpa-alist-snapshot)
           do (advice-remove function universal-toggle-apply-pcpa-function)))



;; Minor mode(s)

;;;###autoload
(define-minor-mode universal-toggle-mode
  "Minor mode to toggle universal, negative and digit arguments.

This minor mode allows the user to replace / toggle the following
`self-insert-command' keybinds:

* Numbers 0 - 9 -> `digit-argument'
* Minus hyphen -> `negative-argument'
* Plus sign -> `universal-argument'

If `universal-toggle-enable-pcpa' is non-nil, this minor mode also allows the
user to predefine `current-prefix-arg' for interactive functions on an
individual basis by setting the variable `universal-toggle-pcpa-alist'."
  :keymap universal-toggle-mode-map
  :lighter " UToggle")

;;;###autoload
(define-globalized-minor-mode global-universal-toggle-mode
  universal-toggle-mode universal-toggle--on
  :group 'universal-toggle
  (if global-universal-toggle-mode
      (progn
        (when universal-toggle-enable-pcpa
          (setq universal-toggle--pcpa-alist-snapshot universal-toggle-pcpa-alist)
          (universal-toggle--add-advices)))
    (progn
      (universal-toggle--remove-advices))))

(defun universal-toggle--on ()
  "Enable `universal-toggle-mode' in every buffer."
  (universal-toggle-mode +1))

;; (setq universal-toggle-pcpa-alist '((next-line . 8) (previous-line . 8) (right-char . 8) (left-char . 8)))



(provide 'universal-toggle)

;; End:

;;; universal-toggle.el ends here
