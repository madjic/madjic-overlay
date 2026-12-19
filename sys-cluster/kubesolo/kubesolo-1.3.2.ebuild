# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

DESCRIPTION="Ultra-lightweight single-node Kubernetes distribution"
HOMEPAGE="https://kubesolo.io/ https://github.com/portainer/kubesolo"
SRC_URI="
	https://github.com/portainer/kubesolo/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${P}-deps.tar.xz
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE=""

# deps tarball is generated locally (see comments below).
RESTRICT="fetch mirror strip"

# Building the full embedded variant also requires containerd/crun/CNI/images
# assets prepared by build/download-deps.sh. This ebuild builds the
# "external_deps" variant, which uses host-provided container runtime/CNI.
RDEPEND="
	app-containers/crun
	net-firewall/iptables
"
BDEPEND=">=dev-lang/go-1.26"

QA_PREBUILT=""

# Generate the Go vendor deps tarball:
#   tar -xzf ${P}.tar.gz
#   cd ${P}
#   GOTOOLCHAIN=local go mod vendor
#   tar -C . -cf - vendor | xz -T0 -9 > ${P}-deps.tar.xz

src_unpack() {
	default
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
	dobin kubesolo
	systemd_dounit "${FILESDIR}/kubesolo.service"
	newinitd "${FILESDIR}/kubesolo.initd" kubesolo
	newconfd "${FILESDIR}/kubesolo.confd" kubesolo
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
