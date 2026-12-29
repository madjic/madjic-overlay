# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)
# Helper for dev-util/mistral-vibe: provides the HTTP transport required by the OpenTelemetry OTLP exporter.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

MY_PV="0.67b2"
MY_P="${PN//-/_}-${MY_PV}"

DESCRIPTION="HTTP transport for OpenTelemetry OTLP exporters"
HOMEPAGE="https://github.com/open-telemetry/opentelemetry-python https://pypi.org/project/opentelemetry-exporter-http-transport/"
SRC_URI="https://files.pythonhosted.org/packages/source/o/opentelemetry-exporter-http-transport/${MY_P}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/opentelemetry-api-1.15[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-api-2[${PYTHON_USEDEP}]
	>=dev-python/requests-2.25[${PYTHON_USEDEP}]
	<dev-python/requests-3[${PYTHON_USEDEP}]
"
