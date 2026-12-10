AC_PREREQ(2.58)
AC_INIT([sfc], [0.019],  [], [], [https://github.com/domichel/sfc])
AM_INIT_AUTOMAKE([foreign subdir-objects])

AC_CONFIG_SRCDIR([src/main.C])


# Checks for programs.
AC_PROG_CXX
AC_PROG_CC

# Checks for libraries.

# Checks for header files.
AC_CHECK_HEADERS([string.h])

# Checks for typedefs, structures, and compiler characteristics.
AC_C_CONST
AC_C_INLINE

# Checks for library functions.
AC_FUNC_SELECT_ARGTYPES
AC_CHECK_FUNCS([bzero select strdup])
AC_CHECK_HEADER(alsa/asoundlib.h, true, AC_MSG_ERROR([Alsa is required]))
AC_PATH_PROG(FLTK_CONFIG, fltk-config, no)
if test "$FLTK_CONFIG" = "no"; then
  AC_MSG_ERROR(no fltk-config is found)
fi

FLTK_CXXFLAGS="`$FLTK_CONFIG --cxxflags`"
FLTK_LIBS="`$FLTK_CONFIG --ldflags` -lasound -lpthread"
AC_SUBST([FLTK_CXXFLAGS])
AC_SUBST([FLTK_LIBS])

AC_CONFIG_FILES(Makefile src/Makefile data/Makefile )
AC_OUTPUT
