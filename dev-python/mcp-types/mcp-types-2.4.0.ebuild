# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-python/mcp: provides Model Context Protocol wire types.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Model Context Protocol wire types"
HOMEPAGE="https://modelcontextprotocol.io https://github.com/modelcontextprotocol/python-sdk https://pypi.org/project/mcp-types/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/pydantic-2.12.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.13.0[${PYTHON_USEDEP}]
"

src_prepare() {
	distutils-r1_src_prepare
	# Remove uv-dynamic-versioning to avoid an extra build dependency.
	sed -i \
		-e '/"uv-dynamic-versioning"/d' \
		-e 's/dynamic = \["version"\]/version = "'"${PV}"'"/' \
		-e '/\[tool.hatch.version\]/,/^$/d' \
		-e '/\[tool.uv-dynamic-versioning\]/,/^$/d' \
		pyproject.toml || die
}
