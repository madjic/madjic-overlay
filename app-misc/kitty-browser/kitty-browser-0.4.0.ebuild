# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral Vibe (mistral/vibe)

EAPI=8

inherit optfeature

DESCRIPTION="Real web browser in your terminal using the Kitty graphics protocol"
HOMEPAGE="https://github.com/graiz/KittyBrowser"
SRC_URI="https://github.com/graiz/KittyBrowser/releases/download/v${PV}/kb-x86_64-unknown-linux-gnu.tar.gz"
S="${WORKDIR}/kb-x86_64-unknown-linux-gnu"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

IUSE="browser"

RDEPEND="browser? ( || (
	www-client/google-chrome
	www-client/google-chrome-beta
	www-client/google-chrome-unstable
	www-client/microsoft-edge
) )"

QA_PREBUILT="usr/bin/kb"

src_install() {
	dodir /usr/bin /usr/share/doc/${PF}
	cp kb "${D}/usr/bin/kb" || die
	chmod +x "${D}/usr/bin/kb" || die
	cp README.md LICENSE "${D}/usr/share/doc/${PF}/" || die
}

pkg_postinst() {
	optfeature "Chrome or Edge browser" "www-client/google-chrome www-client/microsoft-edge"
	elog "KittyBrowser requires Chrome, Chromium, Edge or Brave and a terminal with Kitty graphics support."
	elog "Set KB_CHROME=/path/to/browser if your browser is not detected automatically."
	elog "Run 'kb doctor' to check your setup."
}
