# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-util/mistral-vibe: provides the Model Context Protocol SDK (2.x API).

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Model Context Protocol SDK"
HOMEPAGE="https://modelcontextprotocol.io https://github.com/modelcontextprotocol/python-sdk https://pypi.org/project/mcp/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/anyio-4.9[${PYTHON_USEDEP}]
	>=dev-python/httpx2-2.10.0[${PYTHON_USEDEP}]
	~dev-python/mcp-types-${PV}[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.12.0[${PYTHON_USEDEP}]
	>=dev-python/starlette-0.27[${PYTHON_USEDEP}]
	>=dev-python/python-multipart-0.0.9[${PYTHON_USEDEP}]
	>=dev-python/sse-starlette-3.0.0[${PYTHON_USEDEP}]
	>=dev-python/uvicorn-0.31.1[${PYTHON_USEDEP}]
	>=dev-python/jsonschema-4.20.0[${PYTHON_USEDEP}]
	>=dev-python/pyjwt-2.10.1[crypto,${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.13.0[${PYTHON_USEDEP}]
	>=dev-python/typing-inspection-0.4.1[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-api-1.28.0[${PYTHON_USEDEP}]
"

src_prepare() {
	distutils-r1_src_prepare
	# Remove uv-dynamic-versioning and make version/dependencies static.
	python3 - "${PV}" <<-'PY' || die
	import pathlib, sys
	pv = sys.argv[1]
	p = pathlib.Path("pyproject.toml")
	s = p.read_text()
	s = s.replace('"uv-dynamic-versioning"', '')
	s = s.replace('dynamic = ["version", "dependencies"]', f'version = "{pv}"\ndynamic = []')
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
	deps = f'''dependencies = [
	    "anyio>=4.9",
	    "httpx2>=2.10.0",
	    "mcp-types=={pv}",
	    "pydantic>=2.12.0",
	    "starlette>=0.27",
	    "python-multipart>=0.0.9",
	    "sse-starlette>=3.0.0",
	    "uvicorn>=0.31.1; sys_platform != 'emscripten'",
	    "jsonschema>=4.20.0",
	    "pyjwt[crypto]>=2.10.1",
	    "typing-extensions>=4.13.0",
	    "typing-inspection>=0.4.1",
	    "opentelemetry-api>=1.28.0",
	]
	'''
	s = s.replace('dynamic = []', 'dynamic = []\n' + deps, 1)
	p.write_text(s)
	PY
}
