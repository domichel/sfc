# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="SoundFontCombi - MIDI router to mix and split sounds across devices"
HOMEPAGE="https://slackbuilds.org/repository/15.0/audio/sfc/"
SRC_URI="https://ponce.cc/slackware/sources/repo/"${P}".tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RESTRICT="mirror"

DEPEND="
	media-libs/alsa-lib
	x11-libs/fltk:1=
"
RDEPEND="${DEPEND}"

DOCS=( AUTHORS ChangeLog NEWS README TODO )

src_prepare() {
	default
	# Fix the forgottrn version "0.17" to "0.018".
	sed -i 's/SoundFontCombi v0\.017/SoundFontCombi v0.18/' src/SFSUI.cxx || die "sed window titlebar failed"
	sed -i 's/SoundFontCombi v0\.017/SoundFontCombi v0.18/' src/main.C || die "sed help failed"
}

src_compile() {
	emake \
	CXX="$(tc-getCXX)" \
	CFLAGS="${CFLAGS}" CXXFLAGS="${CXXFLAGS} $(fltk-config --cxxflags)" \
	LDFLAGS="${LDFLAGS}"
}

src_install() {
	# If Makefile supporte DESTDIR and PREFIX=/usr, else fallback manual
	if grep -q "DESTDIR" Makefile src/Makefile 2>/dev/null; then
		emake DESTDIR="${D}" PREFIX="/usr" install
	else
		dobin sfc
	fi

	# Install only existing documentation files
	local doc
	for doc in "${DOCS[@]}"; do
		[[ -f "${doc}" ]] && dodoc "${doc}"
	done
}
