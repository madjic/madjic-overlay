# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="Self-hosted gateway backend for ACP-compatible agents"
HOMEPAGE="https://github.com/arafatamim/ferngeist-acp-gateway"
SRC_URI="https://github.com/arafatamim/ferngeist-acp-gateway/releases/download/v${PV}/ferngeist-gateway_${PV}_linux_amd64_brew.tar.gz"
S="${WORKDIR}"

LICENSE="AGPL-3.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

RDEPEND="!app-misc/ferngeist-gateway"

QA_PREBUILT="usr/bin/ferngeist-gateway"

src_install() {
	dodir /usr/bin /usr/share/man/man1 /usr/share/doc/${PF}
	cp ferngeist-gateway "${D}/usr/bin/ferngeist-gateway" || die
	chmod +x "${D}/usr/bin/ferngeist-gateway" || die
	cp share/man/man1/*.1 "${D}/usr/share/man/man1/" || die
	cp LICENSE README.md THIRD_PARTY_NOTICES.txt "${D}/usr/share/doc/${PF}/" || die
}
