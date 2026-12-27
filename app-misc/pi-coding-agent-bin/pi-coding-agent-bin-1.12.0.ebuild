# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral 5 Nano (mistral/mistral-5-nano)

EAPI=8

DESCRIPTION="Minimal, extensible AI coding agent harness"
HOMEPAGE="https://pi.dev https://github.com/earendil-works/pi"
SRC_URI="https://github.com/earendil-works/pi/releases/download/v${PV}/pi-linux-x64.tar.gz -> ${P}-linux-x64.tar.gz"
S="${WORKDIR}/pi"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

RDEPEND="x11-libs/libxcb"

QA_PREBUILT="
	usr/lib/pi-coding-agent/pi
	usr/lib/pi-coding-agent/native/linux/prebuilds/linux-x64/linux-platform-x11.node
"

src_install() {
	dodir /usr/lib/pi-coding-agent /usr/bin
	cp -a "${S}/." "${D}/usr/lib/pi-coding-agent/" || die
	ln -s ../lib/pi-coding-agent/pi "${D}/usr/bin/pi" || die
}
