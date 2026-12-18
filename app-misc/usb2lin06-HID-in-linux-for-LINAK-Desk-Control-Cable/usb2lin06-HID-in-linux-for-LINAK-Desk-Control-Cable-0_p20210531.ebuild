# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs udev

MY_COMMIT="d68575b89955636f0ca8ddb5441568cbbf69111a"
MY_PN="usb2lin06-HID-in-linux-for-LINAK-Desk-Control-Cable"

DESCRIPTION="Userspace tools for LINAK USB2LIN06 desk control cable"
HOMEPAGE="https://github.com/UrbanskiDawid/usb2lin06-HID-in-linux-for-LINAK-Desk-Control-Cable"
SRC_URI="https://github.com/UrbanskiDawid/${MY_PN}/archive/${MY_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${MY_PN}-${MY_COMMIT}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="udev"
RESTRICT="mirror"

RDEPEND="
	virtual/libusb:1
	udev? ( virtual/udev )
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	emake -C EXAMPLES \
		CC="$(tc-getCXX)" \
		CFLAGS="${CXXFLAGS} -std=c++1y -I../ -I/usr/include/libusb-1.0 -IControler" \
		LFLAGS="${LDFLAGS} -lstdc++ -lusb-1.0" \
		build
}

src_install() {
	dobin EXAMPLES/example-getHeight EXAMPLES/example-getStatus EXAMPLES/example-moveTo
	dodoc README.md

	if use udev; then
		udev_newrules - 90-usb2lin06.rules <<-'EOF'
		# Linak USB2LIN06 desk control cable
		SUBSYSTEM=="usb", ATTR{idVendor}=="12d3", ATTR{idProduct}=="0002", MODE="0660", TAG+="uaccess"
		EOF
	fi
}

pkg_postinst() {
	if use udev; then
		udev_reload
	fi
	elog "Installed: example-getHeight, example-getStatus, example-moveTo"
	elog "Access is granted via udev/uaccess when USE=udev is enabled."
}

pkg_postrm() {
	if use udev; then
		udev_reload
	fi
}
