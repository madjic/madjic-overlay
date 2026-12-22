# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-util/mistral-vibe: provides JSONPath support required by mistralai.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="A Python JSONPath implementation"
HOMEPAGE="https://github.com/sean2077/jsonpath-python https://pypi.org/project/jsonpath-python/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
