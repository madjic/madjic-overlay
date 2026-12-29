# Copyright 2021-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# AI-assisted: OpenCode Mistral 5 Nano (mistral/mistral-5-nano)
# AI-assisted: Mistral Vibe (mistral/vibe)

EAPI=8

inherit shell-completion systemd

MY_PN=${PN%%-bin}

DESCRIPTION="The open source coding agent"
HOMEPAGE="https://opencode.ai"

SRC_URI="
	amd64? (
		cpu_flags_x86_avx2? (
			elibc_glibc? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-x64.tar.gz -> ${P}-amd64.tar.gz )
			elibc_musl? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-x64-musl.tar.gz -> ${P}-amd64-musl.tar.gz )
		)
		!cpu_flags_x86_avx2? (
			elibc_glibc? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-x64-baseline.tar.gz -> ${P}-amd64-baseline.tar.gz )
			elibc_musl? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-x64-baseline-musl.tar.gz -> ${P}-amd64-baseline-musl.tar.gz )
		)
	)
	arm64? (
		elibc_glibc? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-arm64.tar.gz -> ${P}-arm64.tar.gz )
		elibc_musl? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-arm64-musl.tar.gz -> ${P}-arm64-musl.tar.gz )
	)
"

S="${WORKDIR}"
LICENSE="MIT"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"
IUSE="cpu_flags_x86_avx2"
RESTRICT="mirror strip"

RDEPEND="elibc_musl? ( sys-devel/gcc:* )"

QA_PREBUILT="usr/bin/opencode"

src_install() {
	dobin ${MY_PN}
	dosym ${MY_PN} /usr/bin/${MY_PN}2

	local shell
	for shell in bash fish zsh; do
		"${S}/${MY_PN}" --completions "${shell}" > "${MY_PN}.${shell}" || die
	done

	newbashcomp ${MY_PN}.bash ${MY_PN}
	dofishcomp ${MY_PN}.fish
	newzshcomp ${MY_PN}.zsh _${MY_PN}

	systemd_douserunit "${FILESDIR}/${MY_PN}.service"
}
