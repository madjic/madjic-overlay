# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="Real web browser in your terminal using the Kitty graphics protocol"
HOMEPAGE="https://github.com/graiz/KittyBrowser"
SRC_URI="https://github.com/graiz/KittyBrowser/releases/download/v${PV}/kb-x86_64-unknown-linux-gnu.tar.gz"
S="${WORKDIR}/kb-x86_64-unknown-linux-gnu"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

RDEPEND="|| (
	www-client/chromium
	www-client/google-chrome
	www-client/google-chrome-beta
	www-client/google-chrome-unstable
)"

QA_PREBUILT="usr/bin/kb"

src_install() {
	dodir /usr/bin /usr/share/doc/${PF}
	cp kb "${D}/usr/bin/kb" || die
	chmod +x "${D}/usr/bin/kb" || die
	cp README.md LICENSE "${D}/usr/share/doc/${PF}/" || die
}

pkg_postinst() {
	elog "KittyBrowser requires Chrome/Chromium and a terminal with Kitty graphics support."
	elog "Run 'kb doctor' to check your setup."
}
