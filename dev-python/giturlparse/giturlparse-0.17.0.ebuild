# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-util/mistral-vibe: provides Git URL parsing.

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="A Git URL parsing module (supports parsing and rewriting)"
HOMEPAGE="https://github.com/nephila/giturlparse https://pypi.org/project/giturlparse/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
