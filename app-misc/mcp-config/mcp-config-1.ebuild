# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="Example MCP configuration for Pi"
HOMEPAGE="https://pi.dev"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	dodir /usr/share/doc/${PF}
	cp "${FILESDIR}/mcp.json" "${D}/usr/share/doc/${PF}/mcp.json" || die
	cp "${FILESDIR}/README.md" "${D}/usr/share/doc/${PF}/README.md" || die
}

pkg_postinst() {
	elog "Example MCP configuration installed to /usr/share/doc/${PF}/mcp.json"
	elog "Copy it to ~/.pi/agent/mcp.json and adjust paths and tokens."
	elog "Then run: pi mcp list"
}
