# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="MCP server for Gitea and Forgejo repositories"
HOMEPAGE="https://github.com/raohwork/forgejo-mcp"
SRC_URI="https://github.com/raohwork/forgejo-mcp/releases/download/v${PV}/forgejo-mcp.linux.amd64"
S="${WORKDIR}"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

QA_PREBUILT="usr/bin/forgejo-mcp"

src_unpack() {
	:
}

src_install() {
	dodir /usr/bin
	cp "${DISTDIR}/forgejo-mcp.linux.amd64" "${D}/usr/bin/forgejo-mcp" || die
	chmod +x "${D}/usr/bin/forgejo-mcp" || die
}
