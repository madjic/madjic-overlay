# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral Vibe (mistral/mistral-vibe)

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python bindings for the miniaudio library and its decoders"
HOMEPAGE="https://github.com/irmen/pyminiaudio https://pypi.org/project/miniaudio/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="test"

RDEPEND=">=dev-python/cffi-1.12.0[${PYTHON_USEDEP}]"
BDEPEND="${RDEPEND}"

QA_FLAGS_IGNORED="usr/lib/python.*/site-packages/_miniaudio.*.so"
