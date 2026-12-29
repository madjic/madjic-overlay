# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)
# Helper for dev-util/mistral-vibe: provides the OpenTelemetry OTLP HTTP exporter.

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="OpenTelemetry Collector Protobuf over HTTP Exporter"
HOMEPAGE="https://github.com/open-telemetry/opentelemetry-python https://pypi.org/project/opentelemetry-exporter-otlp-proto-http/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/googleapis-common-protos-1.52[${PYTHON_USEDEP}]
	<dev-python/googleapis-common-protos-2[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-api-1.15[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-api-2[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-exporter-http-transport-0.67_beta2[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-exporter-otlp-common-0.67_beta2[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-exporter-otlp-proto-common-${PV}[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-proto-${PV}[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-sdk-${PV}[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-sdk-1.47[${PYTHON_USEDEP}]
	>=dev-python/requests-2.7[${PYTHON_USEDEP}]
	<dev-python/requests-3[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.5.0[${PYTHON_USEDEP}]
"
