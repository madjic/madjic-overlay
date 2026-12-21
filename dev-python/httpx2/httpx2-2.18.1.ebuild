# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-python/mcp and dev-python/mistralai: provides the httpx2 HTTP client.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="The next generation HTTP client (httpx2 fork)"
HOMEPAGE="https://github.com/pydantic/httpx2 https://pypi.org/project/httpx2/"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/anyio-4.10[${PYTHON_USEDEP}]
	~dev-python/httpcore2-${PV}[${PYTHON_USEDEP}]
	>=dev-python/idna-3.18[${PYTHON_USEDEP}]
	>=dev-python/truststore-0.10[${PYTHON_USEDEP}]
"

BDEPEND="
	dev-python/hatch-fancy-pypi-readme[${PYTHON_USEDEP}]
"

src_prepare() {
	distutils-r1_src_prepare
	# Remove uv-dynamic-versioning and make version/dependencies static.
	python3 - "${PV}" <<-'PY' || die
	import pathlib, sys
	pv = sys.argv[1]
	p = pathlib.Path("pyproject.toml")
	s = p.read_text()
	s = s.replace('"uv-dynamic-versioning>=0.14.1"', '')
	s = s.replace('dynamic = ["readme", "version", "dependencies"]', f'version = "{pv}"\ndynamic = ["readme"]')
	# drop uv-dynamic-versioning sections
	out = []
	skip = False
	for line in s.splitlines():
	    if line.startswith('[tool.hatch.version]') or line.startswith('[tool.uv-dynamic-versioning]') or line.startswith('[tool.hatch.metadata.hooks.uv-dynamic-versioning]'):
	        skip = True
	        continue
	    if skip and line.startswith('['):
	        skip = False
	    if skip:
	        continue
	    out.append(line)
	s = '\n'.join(out) + '\n'
	# inject static dependencies after dynamic = ["readme"]
	deps = f'''dependencies = [
	    "truststore>=0.10; sys_platform != 'emscripten'",
	    "httpcore2=={pv}; sys_platform != 'emscripten'",
	    "anyio>=4.10; sys_platform != 'emscripten'",
	    "idna>=3.18",
	    "typing_extensions>=4.5.0; python_version < '3.13'",
	]
	'''
	s = s.replace('dynamic = ["readme"]', 'dynamic = ["readme"]\n' + deps, 1)
	p.write_text(s)
	PY
}
