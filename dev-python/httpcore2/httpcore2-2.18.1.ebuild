# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-python/httpx2: provides the HTTP core transport used by httpx2.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="A minimal low-level HTTP client (httpx2 fork)"
HOMEPAGE="https://github.com/pydantic/httpx2 https://pypi.org/project/httpcore2/"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/h11-0.16[${PYTHON_USEDEP}]
	>=dev-python/truststore-0.10[${PYTHON_USEDEP}]
"

BDEPEND="
	dev-python/hatch-fancy-pypi-readme[${PYTHON_USEDEP}]
"

src_prepare() {
	distutils-r1_src_prepare
	# Remove uv-dynamic-versioning to avoid an extra build dependency.
	sed -i \
		-e '/"uv-dynamic-versioning/d' \
		-e 's/dynamic = \["readme", "version"\]/version = "'"${PV}"'"\ndynamic = ["readme"]/' \
		-e '/\[tool.hatch.version\]/,/^fallback-version = "0.0.0"/d' \
		-e '/\[tool.uv-dynamic-versioning\]/,/^fallback-version = "0.0.0"/d' \
		pyproject.toml || die
}
