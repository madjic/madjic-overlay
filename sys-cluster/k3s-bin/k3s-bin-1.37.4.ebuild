# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)

EAPI=8

inherit linux-info systemd

CONFIG_CHECK="~BRIDGE_NETFILTER ~CFS_BANDWIDTH ~CGROUP_DEVICE ~CGROUP_PERF ~CGROUP_PIDS ~IP_VS ~MEMCG ~NETFILTER_XT_MATCH_COMMENT ~OVERLAY_FS ~VLAN_8021Q ~VXLAN"

DESCRIPTION="Lightweight Kubernetes distribution"
HOMEPAGE="https://k3s.io https://github.com/k3s-io/k3s"
MY_PV="${PV}+k3s1"
SRC_URI="
	amd64? ( https://github.com/k3s-io/k3s/releases/download/v${MY_PV}/k3s -> ${P}-linux-amd64 )
	arm64? ( https://github.com/k3s-io/k3s/releases/download/v${MY_PV}/k3s-arm64 -> ${P}-linux-arm64 )
	arm? ( https://github.com/k3s-io/k3s/releases/download/v${MY_PV}/k3s-armhf -> ${P}-linux-armhf )
"
S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm ~arm64"
RESTRICT="mirror strip"

RDEPEND="
	app-containers/slirp4netns
	app-misc/yq-go
	net-firewall/conntrack-tools
"

QA_PREBUILT="usr/bin/k3s"

pkg_setup() {
	linux-info_pkg_setup
}

src_unpack() {
	:
}

src_install() {
	local archive
	case ${ARCH} in
		amd64) archive="${P}-linux-amd64" ;;
		arm64) archive="${P}-linux-arm64" ;;
		arm) archive="${P}-linux-armhf" ;;
		*) die "Unsupported architecture: ${ARCH}" ;;
	esac

	exeinto /usr/bin
	newexe "${DISTDIR}/${archive}" k3s

	systemd_dounit "${FILESDIR}/k3s.service"
	newinitd "${FILESDIR}/k3s.initd" k3s
	newconfd "${FILESDIR}/k3s.confd" k3s

	insinto /etc/logrotate.d
	newins "${FILESDIR}/k3s.logrotated" k3s
}

pkg_postinst() {
	elog "k3s requires a supported Linux kernel, cgroups v2 and networking tools."
	elog "See https://docs.k3s.io for installation and system requirements."
}
