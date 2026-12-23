# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral 5 Nano (mistral/mistral-5-nano)

# TEMPLATE ONLY: replace the example.invalid upstream placeholders and choose a
# license before publication. It is not immediately buildable.
EAPI=8

DESCRIPTION="C11 ncurses distcc monitor using distccmon-text"
HOMEPAGE="https://example.invalid/distccmon-tui"
SRC_URI="https://example.invalid/distccmon-tui/distccmon-tui-${PV}.tar.gz"

# TODO: Choose a license and add its license text before publication.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="virtual/pkgconfig"
DEPEND="sys-libs/ncurses[unicode]"
RDEPEND="sys-apps/distcc sys-libs/ncurses[unicode]"

src_compile() {
	emake
}

src_test() {
	emake test
}

src_install() {
	emake install PREFIX=/usr DESTDIR="${D}"
}
