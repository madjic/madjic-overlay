# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)
# Helper for dev-util/mistral-vibe: provides PortAudio bindings for audio support.

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Play and record sound with Python"
HOMEPAGE="https://python-sounddevice.readthedocs.io/ https://github.com/spatialaudio/python-sounddevice https://pypi.org/project/sounddevice/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/cffi[${PYTHON_USEDEP}]
	media-libs/portaudio
"

BDEPEND="
	dev-python/cffi[${PYTHON_USEDEP}]
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
"
