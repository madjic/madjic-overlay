# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral Vibe (mistral/vibe)

EAPI=8

DESCRIPTION="Open-source AI assistant and multi-channel gateway"
HOMEPAGE="https://openclaw.ai https://github.com/openclaw/openclaw"
SRC_URI="https://github.com/openclaw/openclaw/releases/download/v${PV}/OpenClaw-${PV}-amd64.AppImage -> ${P}-amd64.AppImage"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

# WebKitGTK, GTK and most X libraries are bundled in the AppImage.
RDEPEND="
	x11-libs/libX11
	x11-libs/libxcb
"

QA_PREBUILT="opt/openclaw/OpenClaw.AppImage"

src_unpack() {
	:
}

src_install() {
	dodir /opt/openclaw /usr/bin
	cp "${DISTDIR}/${P}-amd64.AppImage" \
		"${D}/opt/openclaw/OpenClaw.AppImage" || die
	chmod +x "${D}/opt/openclaw/OpenClaw.AppImage" || die

	cp "${FILESDIR}/openclaw-wrapper.sh" "${D}/usr/bin/openclaw" || die
	chmod +x "${D}/usr/bin/openclaw" || die
}
