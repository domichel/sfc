# sfc
sfc (SoundFontCombi) is a midi router designed to mix the sounds of your sound devices.  Up to 8 sounds can be mixed or split. There are  6 MIDI out ports and 2 MIDI in ports. Up to six different devices can be used to produce combinations of sounds like some synthesizers. 

The connections with your devices are automated. You can load/save your
"mixes" in banks of sounds, and change it via Midi Program Change message
or by the user interface.

The initial import is made from this slackbuild: https://slackbuilds.org/repository/14.1/audio/sfc/

The original home page: https://web.archive.org/web/20090924081248/personal.telefonica.terra.es/web/soudfontcombi/soundfontcombi.html

The original only one author is Josep Andreu, Nick   : Holborn

Dependencies (gentoo's package names):

	media-libs/alsa-lib
	x11-libs/fltk:1=
	dev-buils/autoconf

Installation:

	Download the sources and run
		./configure
		make

	Optional, You may want to pass some compilation FLAGS to make:
		CFLAGS="-O2 -march=native -pipe" CXXFLAGS="${CFLAGS}" \
		LDFLAGS="-Wl,-O1 -Wl,--as-needed -Wl,-z,pack-relative-relocs" \
		make

	On gentoo, you may use the ebuilds from the gentoo directory.
	0.018 will install sfc from the slack archive and 9999 from thie repository.
	They honor the system  *FLAGS and pass 'pkgcheck scan'.
