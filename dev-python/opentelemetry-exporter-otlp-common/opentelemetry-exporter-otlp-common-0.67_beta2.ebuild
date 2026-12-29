# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)
# Helper for dev-util/mistral-vibe: provides shared OTLP exporter utilities.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

MY_PV="0.67b2"
MY_P="${PN//-/_}-${MY_PV}"

DESCRIPTION="OpenTelemetry OTLP HTTP export utilities"
HOMEPAGE="https://github.com/open-telemetry/opentelemetry-python https://pypi.org/project/opentelemetry-exporter-otlp-common/"
SRC_URI="https://files.pythonhosted.org/packages/source/o/opentelemetry-exporter-otlp-common/${MY_P}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/opentelemetry-sdk-1.46.2[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-sdk-1.47[${PYTHON_USEDEP}]
"
