# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# Helper for dev-util/mistral-vibe: provides OpenTelemetry OTLP protobuf encoding.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="OpenTelemetry Protobuf encoding"
HOMEPAGE="https://github.com/open-telemetry/opentelemetry-python https://pypi.org/project/opentelemetry-exporter-otlp-proto-common/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	~dev-python/opentelemetry-proto-${PV}[${PYTHON_USEDEP}]
"
