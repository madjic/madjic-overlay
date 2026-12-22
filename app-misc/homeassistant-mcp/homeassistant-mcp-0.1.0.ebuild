# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="Model Context Protocol server for Home Assistant"
HOMEPAGE="https://github.com/tevonsb/homeassistant-mcp"
COMMIT="da5c30bc5ef83a7dd96fd1ef8122f0b2f3b8c94b"
SRC_URI="https://github.com/tevonsb/homeassistant-mcp/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/homeassistant-mcp-${COMMIT}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="network-sandbox mirror strip"

RDEPEND="net-libs/nodejs:0/26"
BDEPEND="net-libs/nodejs:0/26[npm]"

src_compile() {
	export HOME="${T}/home"
	export npm_config_cache="${T}/npm-cache"
	mkdir -p "${HOME}" "${npm_config_cache}" || die

	npm install --ignore-scripts || die
	npm run build || die
	npm prune --omit=dev --ignore-scripts || die
}

src_install() {
	dodir /usr/lib/homeassistant-mcp /usr/bin
	cp -a "${S}/." "${D}/usr/lib/homeassistant-mcp/" || die
	cp "${FILESDIR}/homeassistant-mcp-wrapper.sh" \
		"${D}/usr/bin/homeassistant-mcp" || die
	chmod +x "${D}/usr/bin/homeassistant-mcp" || die
}

pkg_postinst() {
	elog "Set HASS_HOST and HASS_TOKEN, then configure homeassistant-mcp in ~/.pi/agent/mcp.json."
	elog "Example environment: HASS_HOST=http://homeassistant.local:8123"
}
