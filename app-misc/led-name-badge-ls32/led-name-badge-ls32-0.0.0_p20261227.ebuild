# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral Vibe (vibe-agent/mistral-5-0-nano)

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-single-r1 udev

DESCRIPTION="Upload tool for LED name badges with USB-HID interface"
HOMEPAGE="https://github.com/fossasia/led-name-badge-ls32"

COMMIT="ce2ff5c370d4a9d8b1b6a8c0060eea2029484f2d"
SRC_URI="https://github.com/fossasia/led-name-badge-ls32/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/pyusb[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
	')
"

S="${WORKDIR}/led-name-badge-ls32-${COMMIT}"

src_install() {
	# Install the main Python module
	python_domodule lednamebadge.py

	# Install the command-line scripts
	python_doscript badge led-badge-11x44.py led-badge-12x48.py

	# Install udev rules
	udev_dorules 99-led-badge-44x11.rules

	# Install documentation
	einstalldocs
}

pkg_postinst() {
	udev_reload

	elog "To allow USB access without root, ensure the udev rules are loaded:"
	elog "  sudo udevadm control --reload-rules && sudo udevadm trigger"
	elog ""
	elog "Usage: badge 'Hello World' or badge image.png"
}

pkg_postrm() {
	udev_reload
}
