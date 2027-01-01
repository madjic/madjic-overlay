# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: Mistral 5 Nano (Preview) (vibe-agent/mistral-5-0-nano)

EAPI=8

# Dependency crates from Cargo.lock (generated with pycargoebuild or
# manually); fetched via CARGO_CRATE_URIS and vendored offline by the
# cargo eclass.
CRATES="
	amq-protocol@10.9.0
	amq-protocol-tcp@10.9.0
	amq-protocol-types@10.9.0
	amq-protocol-uri@10.9.0
	android_system_properties@0.1.7
	anstream@1.0.1
	anstyle@1.0.15
	anstyle-parse@1.0.1
	anstyle-query@1.1.6
	anstyle-wincon@3.0.12
	array-const-fn-init@0.1.1
	async-channel@2.5.0
	async-compat@0.2.7
	async-executor@1.14.1
	async-global-executor@3.1.0
	async-lock@3.5.0
	async-rs@0.8.14
	async-task@4.8.0
	async-trait@0.1.95
	atomic-waker@1.1.2
	autocfg@1.5.2
	backon@1.7.1
	bitflags@2.13.4
	block-buffer@0.12.3
	blocking@1.7.0
	bumpalo@3.20.4
	bytes@1.12.2
	cc@1.16.0
	cfg-if@1.0.5
	chacha20@0.10.2
	clap@4.6.10
	clap_builder@4.6.10
	clap_derive@4.6.9
	clap_lex@1.1.2
	colorchoice@1.0.6
	concurrent-queue@2.5.0
	const-oid@0.10.3
	cookie-factory@0.3.3
	core-foundation@0.10.1
	core-foundation-sys@0.8.7
	cpufeatures@0.3.2
	critical-section@1.2.0
	crossbeam-channel@0.5.17
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crypto-common@0.2.2
	data-encoding@2.12.0
	digest@0.11.3
	displaydoc@0.2.7
	either@1.19.0
	equivalent@1.0.3
	errno@0.3.15
	event-listener@5.4.2
	event-listener-strategy@0.5.4
	fastrand@2.5.0
	find-msvc-tools@0.1.18
	fixedbitset@0.5.9
	flume@0.11.1
	flume@0.12.0
	form_urlencoded@1.2.3
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-io@0.3.34
	futures-lite@2.7.0
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	getrandom@0.2.17
	getrandom@0.4.4
	heck@0.5.0
	hickory-net@0.26.4
	hickory-proto@0.26.4
	hickory-resolver@0.26.4
	http@1.6.0
	httparse@1.10.1
	hybrid-array@0.4.16
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	idna@1.1.0
	idna_adapter@1.2.2
	ipconfig@0.3.5
	ipnet@2.12.3
	is_terminal_polyfill@1.70.2
	itoa@1.0.19
	jni@0.22.5
	jni-macros@0.22.5
	jni-sys@0.4.1
	jni-sys-macros@0.4.1
	js-sys@0.3.109
	lapin@4.13.1
	libc@0.2.192
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	memchr@2.8.4
	mio@1.2.6
	moka@0.12.16
	ndk-context@0.1.1
	nom@8.0.0
	num-traits@0.2.19
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	percent-encoding@2.3.2
	pin-project-lite@0.2.19
	piper@0.2.5
	portable-atomic@1.15.0
	potential_utf@0.1.6
	prefix-trie@0.10.2
	proc-macro2@1.0.113
	quote@1.0.47
	r-efi@7.2.0
	rand@0.10.5
	rand_core@0.10.1
	redox_syscall@0.5.18
	resolv-conf@0.7.6
	ring@0.17.14
	rumqttc@0.25.1
	rustc_version@0.4.1
	rustix@1.1.7
	rustversion@1.0.23
	scopeguard@1.2.0
	semver@1.0.28
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_json@1.0.158
	sha1@0.11.0
	shlex@2.0.1
	simd_cesu8@1.2.1
	simdutf8@0.1.5
	slab@0.4.12
	smallvec@1.16.8
	socket2@0.6.7
	spin@0.9.9
	stable_deref_trait@1.2.1
	strsim@0.11.1
	syn@2.0.119
	syn@3.0.12
	synstructure@0.14.0
	system-configuration@0.8.0
	system-configuration-sys@0.6.0
	tagptr@0.2.0
	tcp-stream@0.34.19
	thiserror@2.0.28
	thiserror-impl@2.0.28
	tinystr@0.8.5
	tinyvec@1.13.3
	tokio@1.55.1
	tokio-macros@2.7.2
	tokio-stream@0.1.19
	tokio-util@0.7.20
	tracing@0.1.45
	tracing-core@0.1.37
	tungstenite@0.30.0
	typenum@1.20.1
	unicode-ident@1.0.27
	untrusted@0.9.0
	url@2.5.9
	utf8_iter@1.1.0
	utf8parse@0.2.2
	utf_types@1.0.0
	uuid@1.30.1
	wasi@0.11.1+wasi-snapshot-preview1
	wasm-bindgen@0.2.132
	wasm-bindgen-macro@0.2.132
	wasm-bindgen-macro-support@0.2.132
	wasm-bindgen-shared@0.2.132
	widestring@1.2.1
	windows-link@0.100.0
	windows-link@0.101.0
	windows-link@0.2.1
	windows-registry@0.101.0
	windows-result@0.101.0
	windows-strings@0.101.0
	windows-sys@0.101.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	writeable@0.6.4
	yoke@0.8.4
	yoke-derive@0.8.4
	zerofrom@0.1.8
	zerofrom-derive@0.1.8
	zerotrie@0.2.5
	zerovec@0.11.9
	zerovec-derive@0.11.7
	zmij@1.0.23
"

inherit cargo

DESCRIPTION="Software to control LINAK DeskLine CBD control box standing desks"
HOMEPAGE="https://git.dilg.dev/madjic/deskctl"
# Release tarballs are produced with `make dist` (branch packaging/src-tarball
# of this repository) and attached to a Gitea release tag v<PV>.
SRC_URI="https://git.dilg.dev/madjic/deskctl/releases/download/v${PV}/deskctl-${PV}.tar.gz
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
