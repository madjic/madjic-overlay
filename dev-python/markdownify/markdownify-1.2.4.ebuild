# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)
# Helper for dev-util/mistral-vibe: converts HTML to Markdown.

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Convert HTML to Markdown"
HOMEPAGE="https://github.com/matthewwithanm/python-markdownify https://pypi.org/project/markdownify/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/beautifulsoup4-4.9[${PYTHON_USEDEP}]
	<dev-python/beautifulsoup4-5[${PYTHON_USEDEP}]
"
