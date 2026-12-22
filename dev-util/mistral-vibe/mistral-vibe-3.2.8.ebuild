# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral 5 Nano (mistral/mistral-5-nano)

EAPI=8

DESCRIPTION="Minimal CLI coding agent by Mistral AI"
HOMEPAGE="https://github.com/mistralai/mistral-vibe"
SRC_URI="
	https://github.com/mistralai/mistral-vibe/releases/download/v${PV}/vibe-acp-linux-x86_64-${PV}.tar.gz -> ${P}-acp.tar.gz
	https://github.com/mistralai/mistral-vibe/releases/download/v${PV}/vibe-app-server-linux-x86_64-${PV}.zip -> ${P}-app-server.zip
"
S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# The release assets contain prebuilt Python, native libraries and Rust code.
RESTRICT="mirror strip"
QA_PREBUILT="usr/lib/mistral-vibe/*"

BDEPEND="app-arch/unzip"

src_unpack() {
	mkdir -p "${WORKDIR}/acp" "${WORKDIR}/app-server" || die
	tar -xzf "${DISTDIR}/${P}-acp.tar.gz" -C "${WORKDIR}/acp" || die
	unzip -q "${DISTDIR}/${P}-app-server.zip" -d "${WORKDIR}/app-server" || die
}

src_install() {
	local prefix="/usr/lib/mistral-vibe"

	dodir "${prefix}/acp" "${prefix}/app-server" /usr/bin
	cp -a "${WORKDIR}/acp/." "${D}${prefix}/acp/" || die
	cp -a "${WORKDIR}/app-server/." "${D}${prefix}/app-server/" || die

	# The ACP bundle contains the Rust CLI but not the interactive launcher.
	# Point it at the separately packaged app-server, while preserving overrides.
	cat > "${D}/usr/bin/vibe" <<-EOF
		#!/bin/sh
		export VIBE_APP_SERVER_BIN="\${VIBE_APP_SERVER_BIN:-${prefix}/app-server/vibe-app-server}"
		exec "${prefix}/acp/_internal/vibe/_bin/vibe-rs" "\$@"
	EOF
	fperms 755 /usr/bin/vibe

	dosym ../lib/mistral-vibe/acp/vibe-acp /usr/bin/vibe-acp
	dosym ../lib/mistral-vibe/app-server/vibe-app-server /usr/bin/vibe-app-server
}
