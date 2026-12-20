;;; universal-toggle.el --- Toggleable universal arguments -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Maintainer: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 19, 2026
;; Version: 0.1.0
;; Keywords: convenience mode
;; URL: http://github.com/bormoge/universal-toggle
;; Package-Requires: ((emacs "24.1"))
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
;;; Code:

(defvar universal-toggle-mode-map
  (let ((map (make-sparse-keymap)))
    (define-key map [?\C-u] 'universal-argument)
    (define-key map [?+] 'universal-argument)
    (define-key map [?-] 'negative-argument)
    (define-key map [?0] 'digit-argument)
    (define-key map [?1] 'digit-argument)
    (define-key map [?2] 'digit-argument)
    (define-key map [?3] 'digit-argument)
    (define-key map [?4] 'digit-argument)
    (define-key map [?5] 'digit-argument)
    (define-key map [?6] 'digit-argument)
    (define-key map [?7] 'digit-argument)
    (define-key map [?8] 'digit-argument)
    (define-key map [?9] 'digit-argument)
    (define-key map [kp-add] 'universal-argument)
    (define-key map [kp-subtract] 'negative-argument)
    (define-key map [kp-0] 'digit-argument)
    (define-key map [kp-1] 'digit-argument)
    (define-key map [kp-2] 'digit-argument)
    (define-key map [kp-3] 'digit-argument)
    (define-key map [kp-4] 'digit-argument)
    (define-key map [kp-5] 'digit-argument)
    (define-key map [kp-6] 'digit-argument)
    (define-key map [kp-7] 'digit-argument)
    (define-key map [kp-8] 'digit-argument)
    (define-key map [kp-9] 'digit-argument)
    map)
  "Keymap for `universal-toggle-mode'.")

(define-minor-mode universal-toggle-mode
  "Minor mode to toggle universal, negative and digit arguments.

This minor mode allows the user to replace / toggle the following
`self-insert-command' keybinds:

* Numbers 0 - 9 -> `digit-argument'
* Minus hyphen -> `negative-argument'
* Plus sign -> `universal-argument'"
  :lighter " UToggle")

(provide 'universal-toggle)

;; End:

;;; universal-toggle.el ends here
