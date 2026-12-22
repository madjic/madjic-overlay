# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

inherit go-module

BDEPEND+=" >=dev-lang/go-1.27.4"

DESCRIPTION="GitHub's official MCP Server"
HOMEPAGE="https://github.com/github/github-mcp-server"
SRC_URI="https://github.com/github/github-mcp-server/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/github-mcp-server-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="network-sandbox mirror"

src_unpack() {
	default
	cd "${S}" || die
	ego mod vendor || die
}

src_compile() {
	ego build -mod=vendor -o github-mcp-server ./cmd/github-mcp-server
}

src_install() {
	dodir /usr/bin /usr/share/doc/${PF}
	cp github-mcp-server "${D}/usr/bin/github-mcp-server" || die
	chmod +x "${D}/usr/bin/github-mcp-server" || die
	cp LICENSE README.md third-party-licenses.linux.md "${D}/usr/share/doc/${PF}/" || die
}
