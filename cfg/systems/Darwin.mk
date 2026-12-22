# Special options for OS X
# This assumes the use of Homebrew. Change the paths if using MacPorts or Fink.

BREW_PREFIX = $(shell brew --prefix 2>/dev/null)
export PKG_CONFIG_PATH := /usr/lib/pkgconfig:$(BREW_PREFIX)/lib/pkgconfig:$(BREW_PREFIX)/opt/libconfig/lib/pkgconfig:/opt/X11/lib/pkgconfig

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
