# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="Ultra-lightweight single-node Kubernetes distribution"
HOMEPAGE="https://kubesolo.io/ https://github.com/portainer/kubesolo"
SRC_URI="
	amd64? ( https://github.com/portainer/kubesolo/releases/download/v${PV}/kubesolo-v${PV}-linux-amd64.tar.gz )
	arm64? ( https://github.com/portainer/kubesolo/releases/download/v${PV}/kubesolo-v${PV}-linux-arm64.tar.gz )
	arm? ( https://github.com/portainer/kubesolo/releases/download/v${PV}/kubesolo-v${PV}-linux-arm.tar.gz )
	riscv? ( https://github.com/portainer/kubesolo/releases/download/v${PV}/kubesolo-v${PV}-linux-riscv64.tar.gz )
"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~riscv"
RESTRICT="mirror strip"

RDEPEND="
	!sys-cluster/kubesolo
	app-containers/crun
	net-firewall/iptables
"

QA_PREBUILT="usr/bin/kubesolo"

src_install() {
	dobin kubesolo
	systemd_dounit "${FILESDIR}/kubesolo.service"
	newinitd "${FILESDIR}/kubesolo.initd" kubesolo
	newconfd "${FILESDIR}/kubesolo.confd" kubesolo
}

pkg_postinst() {
	elog "KubeSolo is a single-node Kubernetes distribution."
	elog ""
	elog "Before starting the service, ensure that no other container runtime"
	elog "(Docker, Podman, containerd) is running on this system."
	elog ""
	elog "Start the service with:"
	elog "  systemctl enable --now kubesolo"
	elog "or (OpenRC):"
	elog "  rc-update add kubesolo default && rc-service kubesolo start"
	elog ""
	elog "The admin kubeconfig is written to:"
	elog "  /var/lib/kubesolo/pki/admin/admin.kubeconfig"
	elog ""
	elog "Configuration can be managed with 'kubesolo config' or by editing"
	elog "  /etc/kubesolo/config.yaml"
}
