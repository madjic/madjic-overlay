# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Minimal CLI coding agent by Mistral AI"
HOMEPAGE="https://github.com/mistralai/mistral-vibe"
SRC_URI="https://github.com/mistralai/mistral-vibe/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# Tests require network access and additional test-only dependencies.
RESTRICT="test"

RDEPEND="
	=dev-python/agent-client-protocol-0.9.0[${PYTHON_USEDEP}]
	>=dev-python/anyio-4.12.0[${PYTHON_USEDEP}]
	>=dev-python/cachetools-5.5.0[${PYTHON_USEDEP}]
	>=dev-python/certifi-2026.4.22[${PYTHON_USEDEP}]
	>=dev-python/charset-normalizer-3.4.4[${PYTHON_USEDEP}]
	>=dev-python/cryptography-44.0.0[${PYTHON_USEDEP}]
	>=dev-python/gitpython-3.1.46[${PYTHON_USEDEP}]
	>=dev-python/giturlparse-0.14.0[${PYTHON_USEDEP}]
	>=dev-python/google-auth-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/httpx-0.28.1[${PYTHON_USEDEP}]
	>=dev-python/jsonpatch-1.33[${PYTHON_USEDEP}]
	>=dev-python/keyring-25.6.0[${PYTHON_USEDEP}]
	>=dev-python/markdownify-1.2.2[${PYTHON_USEDEP}]
	>=dev-python/mcp-1.14.0 <dev-python/mcp-2.0[${PYTHON_USEDEP}]
	=dev-python/mistralai-2.4.4[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-api-1.39.1[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-exporter-otlp-proto-http-1.39.1[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-sdk-1.39.1[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-semantic-conventions-0.60_beta1[${PYTHON_USEDEP}]
	>=dev-python/packaging-24.1[${PYTHON_USEDEP}]
	>=dev-python/pexpect-4.9.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.12.4[${PYTHON_USEDEP}]
	>=dev-python/pydantic-settings-2.12.0[${PYTHON_USEDEP}]
	>=dev-python/pyperclip-1.11.0[${PYTHON_USEDEP}]
	>=dev-python/python-dotenv-1.0.0[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-6.0.0[${PYTHON_USEDEP}]
	>=dev-python/requests-2.20.0[${PYTHON_USEDEP}]
	>=dev-python/rich-14.0.0[${PYTHON_USEDEP}]
	>=dev-python/sounddevice-0.5.1[${PYTHON_USEDEP}]
	=dev-python/textual-8.2.4[${PYTHON_USEDEP}]
	>=dev-python/textual-speedups-0.2.1[${PYTHON_USEDEP}]
	>=dev-python/tomli-w-1.2.0[${PYTHON_USEDEP}]
	>=dev-python/tree-sitter-0.25.2[${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-bash-0.25.1[${PYTHON_USEDEP}]
	>=dev-python/watchfiles-1.1.1[${PYTHON_USEDEP}]
	>=dev-python/websockets-13.0[${PYTHON_USEDEP}]
	>=dev-python/zstandard-0.25.0[${PYTHON_USEDEP}]
"
BDEPEND="
	>=dev-python/editables-0.5[${PYTHON_USEDEP}]
	>=dev-python/hatch-vcs-0.4.0[${PYTHON_USEDEP}]
"
