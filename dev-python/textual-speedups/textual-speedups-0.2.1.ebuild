# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
# AI-assisted: Mistral Vibe (mistral/vibe)
# Helper for dev-util/mistral-vibe: provides optional Rust speedups for Textual.

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{11..14} )
RUST_MIN_VER="1.75"

CRATES="
	autocfg@1.4.0
	heck@0.5.0
	indoc@2.0.6
	libc@0.2.172
	memoffset@0.9.1
	once_cell@1.21.3
	portable-atomic@1.11.0
	proc-macro2@1.0.95
	pyo3-build-config@0.27.1
	pyo3-ffi@0.27.1
	pyo3-macros-backend@0.27.1
	pyo3-macros@0.27.1
	pyo3@0.27.1
	quote@1.0.40
	syn@2.0.101
	target-lexicon@0.13.2
	unicode-ident@1.0.18
	unindent@0.2.4
"

inherit cargo distutils-r1

DESCRIPTION="Speedups for Textual TUI framework"
HOMEPAGE="https://github.com/willmcgugan/textual-speedups https://pypi.org/project/textual-speedups/"
SRC_URI="
	https://files.pythonhosted.org/packages/source/t/textual-speedups/textual_speedups-${PV}.tar.gz
	$(cargo_crate_uris)
"
S="${WORKDIR}/textual_speedups-${PV}"

LICENSE="MIT Apache-2.0-with-LLVM-exceptions Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	>=dev-util/maturin-1.8
	<dev-util/maturin-2.0
"

QA_FLAGS_IGNORED="usr/lib/python.*/site-packages/textual_speedups/.*"

src_unpack() {
	tar -xf "${DISTDIR}/textual_speedups-${PV}.tar.gz" -C "${WORKDIR}" || die
	cargo_src_unpack
}
