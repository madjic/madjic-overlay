# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Dependency crates from Cargo.lock (generated with pycargoebuild or
# manually); fetched via CARGO_CRATE_URIS and vendored offline by the
# cargo eclass.
CRATES="
	anstream@1.0.1
	anstyle-parse@1.0.1
	anstyle-query@1.1.6
	anstyle-wincon@3.0.12
	anstyle@1.0.15
	clap@4.6.10
	clap_builder@4.6.10
	clap_derive@4.6.9
	clap_lex@1.1.2
	colorchoice@1.0.6
	heck@0.5.0
	is_terminal_polyfill@1.70.2
	once_cell_polyfill@1.70.2
	proc-macro2@1.0.113
	quote@1.0.47
	strsim@0.11.1
	syn@3.0.12
	unicode-ident@1.0.27
	utf8parse@0.2.2
	windows-link@0.101.0
	windows-sys@0.101.0
"

inherit cargo

DESCRIPTION="Software to control LINAK DeskLine CBD control box standing desks"
HOMEPAGE="https://git.dilg.dev/madjic/deskcontrol"
# Release tarballs are produced with `make dist` (branch packaging/src-tarball
# of this repository) and attached to a Gitea release tag v<PV>.
SRC_URI="https://git.dilg.dev/madjic/deskcontrol/releases/download/v${PV}/deskcontrol-${PV}.tar.gz
	${CARGO_CRATE_URIS}"

# No license file exists in the repository yet; the owner has to choose a
# license and set LICENSE accordingly before this ebuild is used in a
# repository.
SLOT="0"
KEYWORDS="~amd64"
# Modular USE flags (owner decision, PR #42); they map to the Cargo feature
# flags of Cargo.toml as follows: httpd->rest, wayland->wayland-gui,
# usb->usb2lin06, the remaining flags map 1:1. All are disabled by default.
# "bluetooth" is reserved for possible future use and currently enables
# no Cargo feature.
IUSE="httpd wayland mqtt rabbitmq websocket syslog usb bluetooth"

BDEPEND="dev-lang/rust"

src_unpack() {
	cargo_src_unpack
}

src_configure() {
	local myfeatures=(
		$(usev httpd rest)
		$(usev wayland wayland-gui)
		$(usev mqtt)
		$(usev rabbitmq)
		$(usev websocket)
		$(usev syslog)
		$(usev usb usb2lin06)
	)
	cargo_src_configure
}

src_compile() {
	cargo_src_compile
}

src_test() {
	cargo_src_test
}

src_install() {
	cargo_src_install
	dodoc README.md
}
