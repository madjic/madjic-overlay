# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

inherit go-module

BDEPEND+=" >=dev-lang/go-1.27.4"

DESCRIPTION="Self-hosted gateway backend for ACP-compatible agents"
HOMEPAGE="https://github.com/arafatamim/ferngeist-acp-gateway"
SRC_URI="https://github.com/arafatamim/ferngeist-acp-gateway/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/ferngeist-acp-gateway-${PV}"

LICENSE="AGPL-3.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="network-sandbox mirror"

RDEPEND="!app-misc/ferngeist-gateway-bin"

src_unpack() {
	default
	cd "${S}" || die
	ego mod vendor || die
}

src_compile() {
	ego build -mod=vendor \
		-ldflags "-X main.buildVersion=v${PV} -X main.buildCommit=v${PV}" \
		-o ferngeist-gateway ./cmd/ferngeist
}

src_install() {
	dodir /usr/bin /usr/share/doc/${PF}
	cp ferngeist-gateway "${D}/usr/bin/ferngeist-gateway" || die
	chmod +x "${D}/usr/bin/ferngeist-gateway" || die
	cp LICENSE README.md THIRD_PARTY_NOTICES.txt "${D}/usr/share/doc/${PF}/" || die
}
