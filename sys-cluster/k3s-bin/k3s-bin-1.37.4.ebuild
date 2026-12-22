# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)

EAPI=8

DESCRIPTION="Lightweight Kubernetes distribution"
HOMEPAGE="https://k3s.io https://github.com/k3s-io/k3s"
MY_PV="1.37.4+k3s1"
SRC_URI="https://github.com/k3s-io/k3s/releases/download/v${MY_PV}/k3s -> ${P}-linux-amd64"
S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror strip"

QA_PREBUILT="usr/bin/k3s"

src_unpack() {
	:
}

src_install() {
	dodir /usr/bin
	cp "${DISTDIR}/${P}-linux-amd64" "${D}/usr/bin/k3s" || die
	chmod +x "${D}/usr/bin/k3s" || die
}

pkg_postinst() {
	elog "k3s requires a supported Linux kernel, cgroups v2 and networking tools."
	elog "See https://docs.k3s.io for installation and system requirements."
}
