# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral 5 Nano (Preview) (vibe-agent/mistral-5-0-nano)

EAPI=8

inherit cargo git-r3

DESCRIPTION="Software to control LINAK DeskLine CBD control box standing desks"
HOMEPAGE="https://git.dilg.dev/madjic/deskctl"
EGIT_REPO_URI="https://git.dilg.dev/madjic/deskctl.git"

# No license file exists in the repository yet; the owner has to choose a
# license and set LICENSE accordingly before this ebuild is used in a
# repository.
SLOT="0"
# Modular USE flags (owner decision, PR #42); they map to the Cargo feature
# flags of Cargo.toml as follows: httpd->rest, wayland->wayland-gui,
# usb->usb2lin06, the remaining flags map 1:1. All are disabled by default.
# "bluetooth" is reserved for possible future use and currently enables
# no Cargo feature.
IUSE="httpd wayland mqtt rabbitmq websocket syslog usb bluetooth"

BDEPEND="dev-lang/rust"

src_unpack() {
	git-r3_src_unpack
	cargo_live_src_unpack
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
