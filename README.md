# sfc

## https://github.com/domichel/sfc

sfc (SoundFontCombi) is a midi router designed to mix the sounds of your sound devices.  Up to 8 sounds can be mixed or split. There are  6 MIDI out ports and 2 MIDI in ports. Up to six different devices can be used to produce combinations of sounds like some synthesizers. 

The connections with your devices are automated. You can load/save your
"mixes" in banks of sounds, and change it via Midi Program Change message
or by the user interface.

The initial import is made from this slackbuild: https://slackbuilds.org/repository/14.1/audio/sfc/

The original home page: https://web.archive.org/web/20110501034100/http://personal.telefonica.terra.es/web/soudfontcombi/soundfontcombi.html

The original only one author is Josep Andreu, Nick   : Holborn

## Installation

### From a Git clone (requires `autoconf` and `automake`)

```bash
git clone https://github.com/domichel/sfc.git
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

### Gentoo

Two ebuilds are provided in the `gentoo/` directory:
  - `sfc-0.018.ebuild`: last original stable release
  - `sfc-9999.ebuild`: live ebuild from Git

## More information

Consult the wiki: https://github.com/domichel/sfc/wiki/About-SoundFontCombi
