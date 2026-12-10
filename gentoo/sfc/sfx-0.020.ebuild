# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="SoundFontCombi - MIDI router to mix and split sounds across devices"
HOMEPAGE="https://slackbuilds.org/repository/15.0/audio/sfc/"
SRC_URI="https://github.com/domichel/sfc/releases/download/${PV}/sfc-${PV}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RESTRICT="mirror"

DEPEND="
	media-libs/alsa-lib
	x11-libs/fltk:1=
"
RDEPEND="${DEPEND}"
