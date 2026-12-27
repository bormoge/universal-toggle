[![License](https://img.shields.io/badge/License-GPL--3.0--or--later-blue.svg)](https://github.com/bormoge/universal-toggle)

# universal-toggle
Toggleable universal arguments.

### Table of Contents
- [Introduction](#introduction)
- [Installation](#installation)
- [Testing](#testing)
- [Contributions](#contributions)
- [License](#license)

## Introduction
**universal-toggle** provides an Emacs minor mode that replaces the `self-insert-command` keybinds 1 to 9, as well as the minus hyphen (-) and the plus sign (+) with, respectively, the functions `digit-argument`, `negative-argument`, and `universal-argument`.  

## Installation
You can install **universal-toggle** using **one** of the following methods: 

<details>
<summary><b>use-package</b></summary>

```elisp
(use-package universal-toggle
  :vc (:url "https://github.com/bormoge/universal-toggle"
            :rev :newest
            :branch "main"
            :vc-backend Git))
```

</details>

## Testing
To test **universal-toggle** use the following commands in your Linux terminal:

```shell
cd /path/to/universal-toggle/tests
emacs -Q --batch -l universal-toggle-tests.el
```

## Contributions
Issues, pull requests, and forks are welcome.

Here is a tentative list of things to consider when contributing:


* When making a pull request, make sure the commits adhere to the [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) specification.
* Make sure commits are modular; one feat/fix/doc/etc at a time.  

## License

SPDX-License-Identifier: GPL-3.0-or-later

This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <https://www.gnu.org/licenses/>.
