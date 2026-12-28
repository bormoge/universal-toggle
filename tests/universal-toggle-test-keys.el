;;; universal-toggle-test-keys.el --- Test universal-toggle key sequences -*- lexical-binding: t; -*-

;; Copyright (C) 2026-2027

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Maintainer: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 20, 2026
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
;; Test `universal-toggle' key sequences.
;;
;;; Code:

(require 'ert)

(load-file "../universal-toggle.el")

(ert-deftest universal-toggle-test-keys-universal-argument ()
  (should (equal (lookup-key universal-toggle-mode-map [?\C-u]) 'universal-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?+]) 'universal-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-add]) 'universal-argument)))

(ert-deftest universal-toggle-test-keys-negative-argument ()
  (should (equal (lookup-key universal-toggle-mode-map [?-]) 'negative-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-subtract]) 'negative-argument)))

(ert-deftest universal-toggle-test-keys-digit-argument ()
  (should (equal (lookup-key universal-toggle-mode-map [?0]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?1]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?2]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?3]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?4]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?5]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?6]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?7]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?8]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [?9]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-0]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-1]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-2]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-3]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-4]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-5]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-6]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-7]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-8]) 'digit-argument))
  (should (equal (lookup-key universal-toggle-mode-map [kp-9]) 'digit-argument)))

(provide 'universal-toggle-test-keys)

;; End:

;;; universal-toggle-test-keys.el ends here
