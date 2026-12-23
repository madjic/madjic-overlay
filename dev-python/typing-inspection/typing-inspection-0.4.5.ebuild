# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral Vibe (mistral/mistral-vibe)

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Runtime typing introspection tools"
HOMEPAGE="https://github.com/pydantic/typing-inspection https://pypi.org/project/typing-inspection/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="test"

RDEPEND=">=dev-python/typing-extensions-4.15.0[${PYTHON_USEDEP}]"
