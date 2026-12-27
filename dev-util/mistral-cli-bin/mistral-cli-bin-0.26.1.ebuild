# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral Vibe (mistral/mistral-vibe)

EAPI=8

DESCRIPTION="Official Mistral AI CLI for Mistral Studio (prebuilt binary)"
HOMEPAGE="https://docs.mistral.ai/studio/mistral-cli https://github.com/mistralai/cli"
SRC_URI="
	amd64? ( https://github.com/mistralai/cli/releases/download/cli/v${PV}/mistral-linux-x64 -> ${P}-linux-x64 )
	arm64? ( https://github.com/mistralai/cli/releases/download/cli/v${PV}/mistral-linux-arm64 -> ${P}-linux-arm64 )
"

S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"
RESTRICT="mirror strip"

RDEPEND="sys-libs/glibc"

QA_PREBUILT="usr/bin/mistral"

src_unpack() {
	mkdir -p "${S}" || die
	if use amd64; then
		cp "${DISTDIR}/${P}-linux-x64" "${S}/mistral" || die
	elif use arm64; then
		cp "${DISTDIR}/${P}-linux-arm64" "${S}/mistral" || die
	else
		die "Unsupported architecture: expected amd64 or arm64"
	fi
}

src_install() {
	dobin mistral
}
