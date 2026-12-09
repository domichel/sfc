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

## Installation

### From a Git clone (requires `autoconf` and `automake`)

```bash
git clone https://github.com<your-username>/sfc.git
cd sfc
autoreconf -fi
./configure --prefix=/usr/local
make
sudo make install
```

### From a release tarball (if `configure` is pre-generated)

```bash
tar -xvf sfc-0.019.tar.gz
cd sfc-0.019
./configure --prefix=/usr/local
make
sudo make install
```

### Dependencies
* **ALSA** development libraries (`libasound2-dev` / `alsa-lib-devel`)
* **FLTK** development libraries (`libfltk1.3-dev` or `libfltk1.4-dev` / `fltk-devel`)
* Standard build tools (`gcc`/`g++`, `make`, `autoconf`, `automake`)
