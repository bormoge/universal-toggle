;;; universal-toggle-test-get-pcpa.el --- Test universal-toggle--get-pcpa -*- lexical-binding: t; -*-

;; Copyright (C) 2026-2027

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Maintainer: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 27, 2026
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
;; Test `universal-toggle--get-pcpa' function.
;;
;;; Code:

(require 'ert)

(load-file "../universal-toggle.el")

(ert-deftest universal-toggle-test-get-pcpa-ignore-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'ignore)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 5))))

(ert-deftest universal-toggle-test-get-pcpa-override-cpa-1 ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'override)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 14))))

(ert-deftest universal-toggle-test-get-pcpa-override-cpa-2 ()
  (let* ((test-prefix nil)
         (universal-toggle-get-cpa-method 'override)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 5))))

(ert-deftest universal-toggle-test-get-pcpa-add-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'add)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 19))))

(ert-deftest universal-toggle-test-get-pcpa-multiply-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'multiply)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 70))))

(ert-deftest universal-toggle-test-get-pcpa-subtract-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'subtract)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) -9))))

(ert-deftest universal-toggle-test-get-pcpa-inverse-subtract-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'inverse-subtract)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 9))))

(ert-deftest universal-toggle-test-get-pcpa-divide-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'divide)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 0))))

(ert-deftest universal-toggle-test-get-pcpa-inverse-divide-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method 'inverse-divide)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 2))))

(ert-deftest universal-toggle-test-get-pcpa-otherwise-cpa ()
  (let* ((test-prefix 14)
         (universal-toggle-get-cpa-method t)
         (universal-toggle--pcpa-alist-snapshot '((next-line . 5))))
    (should (equal (universal-toggle--get-pcpa 'next-line test-prefix) 14))))

(provide 'universal-toggle-test-get-pcpa)

;; End:

;;; universal-toggle-test-get-pcpa.el ends here
