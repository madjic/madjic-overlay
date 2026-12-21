# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CMAKE_BUILD_TYPE=Release

inherit cmake

MY_COMMIT="46d95613ed7f2bbbd87a9d20eb8f4a51b1cd1ca0"

DESCRIPTION="A full graphical web browser for Kitty terminal"
HOMEPAGE="https://github.com/chase/awrit"
SRC_URI="https://github.com/chase/awrit/archive/${MY_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${MY_COMMIT}"

PATCHES=(
	"${FILESDIR}/${P}-cmake-source-group.patch"
	"${FILESDIR}/${P}-destdir.patch"
)

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

# Upstream build downloads CEF and googletest via CMake FetchContent.
RESTRICT="network-sandbox mirror"

RDEPEND="
	app-accessibility/at-spi2-core:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/mesa
	net-print/cups
	sys-apps/dbus
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libdrm
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
	app-alternatives/ninja
"

src_prepare() {
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=OFF
	)
	cmake_src_configure
}
