# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools git-r3
# toolchain-funcs

DESCRIPTION="SoundFontCombi - MIDI router to mix and split sounds across devices"
HOMEPAGE="https://slackbuilds.org/repository/15.0/audio/sfc/"
EGIT_REPO_URI="https://github.com/domichel/"${PN}".git"

LICENSE="GPL-2"
SLOT="0"

RESTRICT="mirror"

DEPEND="
	media-libs/alsa-lib
	x11-libs/fltk:1=
"
RDEPEND="${DEPEND}"

DOCS=( AUTHORS ChangeLog NEWS README README.md TODO )

src_prepare() {
	default
	# Set the version to "0.09999" in window titlebar and help text.
	sed -i 's/SoundFontCombi v0\.019/SoundFontCombi v0.09999/' src/SFSUI.cxx || die "sed window titlebar failed"
	sed -i 's/SoundFontCombi v0\.019/SoundFontCombi v0.09999/' src/main.C || die "sed help failed"
	eautoreconf
}
