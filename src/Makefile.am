presetdir = $(prefix)/share/${PACKAGE}/
DEFS = -DPRESETDIR=\"$(presetdir)\" @DEFS@
bin_PROGRAMS = sfc
sfc_SOURCES = main.C \
        sinte.C \
	sfsFileIO.C \
	sfsMidiIn.C \
	sfsMidiOut.C \
        SFSUI.cxx \
        SFSUI.h \
        SFSmi.h
sfc_CPPFLAGS = $(FLTK_CXXFLAGS)
sfc_LDADD = $(FLTK_LIBS)
