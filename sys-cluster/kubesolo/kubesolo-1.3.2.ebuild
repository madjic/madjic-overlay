# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

DESCRIPTION="Ultra-lightweight single-node Kubernetes distribution"
HOMEPAGE="https://kubesolo.io/ https://github.com/portainer/kubesolo"
SRC_URI="https://github.com/portainer/kubesolo/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE=""

RESTRICT="network-sandbox mirror strip"

# Building the full embedded variant also requires containerd/crun/CNI/images
# assets prepared by build/download-deps.sh. This ebuild builds the
# "external_deps" variant, which uses host-provided container runtime/CNI.
RDEPEND="
	!sys-cluster/kubesolo-bin
	app-containers/crun
	net-firewall/iptables
"
BDEPEND=">=dev-lang/go-1.26.11"

QA_PREBUILT="usr/bin/kubesolo"

src_unpack() {
	default
	cd "${S}" || die
	ego mod vendor || die
}

src_prepare() {
	default
	# Use vendored Go modules.
	export GOFLAGS="-mod=vendor"
}

src_compile() {
	export CGO_ENABLED=1
	export CGO_CFLAGS="-DSQLITE_ENABLE_DBSTAT_VTAB"
	export GOFLAGS="-mod=vendor"

	local k8s_version
	k8s_version="$(awk '/k8s\.io\/kubernetes/ && !/>/ {gsub(/^[ \t]+|[ \t]+$/, "", $2); print $2}' go.mod)"

	local ldflags=(
		-s -w
		-X "main.Version=${PV}"
		-X "main.Commit=v${PV}"
		-X "main.BuildDate=1970-01-01T00:00:00Z"
		-X "k8s.io/component-base/version.gitVersion=${k8s_version}+kubesolo-v${PV}"
	)

	ego build -tags external_deps -ldflags "${ldflags[*]}" -o kubesolo ./cmd/kubesolo
}

src_install() {
	dodir /usr/bin /usr/lib/systemd/system /etc/init.d /etc/conf.d
	cp kubesolo "${D}/usr/bin/kubesolo" || die
	chmod +x "${D}/usr/bin/kubesolo" || die
	cp "${FILESDIR}/kubesolo.service" "${D}/usr/lib/systemd/system/kubesolo.service" || die
	cp "${FILESDIR}/kubesolo.initd" "${D}/etc/init.d/kubesolo" || die
	chmod +x "${D}/etc/init.d/kubesolo" || die
	cp "${FILESDIR}/kubesolo.confd" "${D}/etc/conf.d/kubesolo" || die
}

pkg_postinst() {
	elog "This source-built kubesolo uses the external_deps variant."
	elog "It expects a host-provided container runtime/CNI setup."
	elog ""
	elog "Configure runtime endpoint and options in /etc/kubesolo/config.yaml"
	elog "(see https://github.com/portainer/kubesolo/blob/main/docs/configuration/config-file.md)."
	elog ""
	elog "For the fully self-contained single-binary variant, use sys-cluster/kubesolo-bin."
}
