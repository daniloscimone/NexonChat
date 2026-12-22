# Special options for OS X
# This assumes the use of Homebrew. Change the paths if using MacPorts or Fink.

BREW_PREFIX = $(shell brew --prefix 2>/dev/null)
BREW_PC_PATHS = $(BREW_PREFIX)/lib/pkgconfig
BREW_PC_PATHS += $(BREW_PREFIX)/opt/toxcore/lib/pkgconfig
BREW_PC_PATHS += $(BREW_PREFIX)/opt/libconfig/lib/pkgconfig
BREW_PC_PATHS += $(BREW_PREFIX)/opt/openal-soft/lib/pkgconfig
BREW_PC_PATHS += $(BREW_PREFIX)/opt/freealut/lib/pkgconfig
BREW_PC_PATHS += $(BREW_PREFIX)/opt/curl/lib/pkgconfig
BREW_PC_PATHS += $(BREW_PREFIX)/opt/libnotify/lib/pkgconfig
export PKG_CONFIG_PATH := $(subst $(eval) $(eval),:,$(strip $(BREW_PC_PATHS))):/usr/lib/pkgconfig:/opt/X11/lib/pkgconfig
export CPATH := $(BREW_PREFIX)/include:$(BREW_PREFIX)/opt/toxcore/include:$(BREW_PREFIX)/opt/openal-soft/include:$(BREW_PREFIX)/opt/freealut/include:$(CPATH)
export LIBRARY_PATH := $(BREW_PREFIX)/lib:$(BREW_PREFIX)/opt/toxcore/lib:$(BREW_PREFIX)/opt/openal-soft/lib:$(BREW_PREFIX)/opt/freealut/lib:$(LIBRARY_PATH)

LIBS := $(filter-out ncursesw, $(LIBS))

# OS X ships a usable, recent version of ncurses, but calls it ncurses not ncursesw.
LDFLAGS += -lncurses -lalut -ltoxcore -lcurl -lconfig -lqrencode -lpng -lopenal -g
CFLAGS += -I$(BREW_PREFIX)/opt/freealut/include -I$(BREW_PREFIX)/opt/glib/include/glib-2.0 \
	-I$(BREW_PREFIX)/opt/glib/lib/glib-2.0/include -g

OSX_LIBRARIES = -lobjc -lresolv
OSX_FRAMEWORKS = -framework Foundation -framework CoreFoundation -framework AVFoundation \
	-framework QuartzCore -framework CoreMedia
OSX_VIDEO = osx_video.m

LDFLAGS += $(OSX_LIBRARIES) $(OSX_FRAMEWORKS)
OBJ += osx_video.o
