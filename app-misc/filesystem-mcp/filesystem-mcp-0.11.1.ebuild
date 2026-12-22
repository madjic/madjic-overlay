# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="MCP server for filesystem access"
HOMEPAGE="https://github.com/mark3labs/mcp-filesystem-server"
SRC_URI="https://github.com/mark3labs/mcp-filesystem-server/releases/download/v${PV}/mcp-filesystem-server_linux_amd64.tar.gz"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

QA_PREBUILT="usr/bin/mcp-filesystem-server"

src_install() {
	dodir /usr/bin /usr/share/doc/${PF}
	cp mcp-filesystem-server "${D}/usr/bin/mcp-filesystem-server" || die
	chmod +x "${D}/usr/bin/mcp-filesystem-server" || die
	cp LICENSE README.md "${D}/usr/share/doc/${PF}/" || die
}
