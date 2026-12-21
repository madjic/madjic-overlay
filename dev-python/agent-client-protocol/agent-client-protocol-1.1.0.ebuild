# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-util/mistral-vibe: provides the Agent Client Protocol Python SDK.

EAPI=8

DISTUTILS_USE_PEP517=pdm-backend
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python implementation of Agent Client Protocol (ACP)"
HOMEPAGE="https://github.com/agentclientprotocol/python-sdk https://pypi.org/project/agent-client-protocol/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/pydantic-2.7[${PYTHON_USEDEP}]
	>=dev-python/pydantic-core-2.18.1[${PYTHON_USEDEP}]
"
