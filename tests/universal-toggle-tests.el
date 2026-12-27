;;; universal-toggle-tests.el --- Tests for universal-toggle -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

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
;; Tests for `universal-toggle'
;;
;;; Code:

(require 'ert)

(when noninteractive
  (load-file (expand-file-name "universal-toggle-test-keys.el"
                               (file-name-directory load-file-name)))
  (load-file (expand-file-name "universal-toggle-test-get-pcpa.el"
                               (file-name-directory load-file-name)))
  (let ((stats (ert-run-tests-batch "^universal-toggle-test-")))
    (kill-emacs (ert-stats-completed-unexpected stats))))

;; End:

;;; universal-toggle-tests.el ends here
