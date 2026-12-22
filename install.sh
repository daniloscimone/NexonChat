#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
JOBS=${JOBS:-2}
INSTALL_PREFIX=

fail() {
    printf 'Errore: %s\n' "$*" >&2
    exit 1
}

run_as_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    else
        fail "servono privilegi amministrativi: installa sudo oppure esegui questo script come root"
    fi
}

case "$(uname -s)" in
    Darwin)
        command -v brew >/dev/null 2>&1 || fail "Homebrew non trovato. Installalo da https://brew.sh e riprova."
        brew install toxcore curl qrencode openal-soft freealut libconfig libpng libnotify pkgconf ncurses
        INSTALL_PREFIX=$(brew --prefix)
        export PKG_CONFIG_PATH="$INSTALL_PREFIX/lib/pkgconfig:$INSTALL_PREFIX/opt/toxcore/lib/pkgconfig:$INSTALL_PREFIX/opt/libconfig/lib/pkgconfig:$INSTALL_PREFIX/opt/openal-soft/lib/pkgconfig:$INSTALL_PREFIX/opt/freealut/lib/pkgconfig:$INSTALL_PREFIX/opt/curl/lib/pkgconfig:$INSTALL_PREFIX/opt/libnotify/lib/pkgconfig:/usr/lib/pkgconfig:/opt/X11/lib/pkgconfig"
        export CPATH="$INSTALL_PREFIX/include:$INSTALL_PREFIX/opt/toxcore/include:$INSTALL_PREFIX/opt/openal-soft/include:$INSTALL_PREFIX/opt/freealut/include:${CPATH:-}"
        export LIBRARY_PATH="$INSTALL_PREFIX/lib:$INSTALL_PREFIX/opt/toxcore/lib:$INSTALL_PREFIX/opt/openal-soft/lib:$INSTALL_PREFIX/opt/freealut/lib:${LIBRARY_PATH:-}"
        ;;
    Linux)
        if command -v apt-get >/dev/null 2>&1; then
            run_as_root apt-get update
            run_as_root apt-get install -y \
                build-essential \
                libalut-dev \
                libconfig-dev \
                libcurl4-openssl-dev \
                libncursesw5-dev \
                libnotify-dev \
                libopenal-dev \
                libqrencode-dev \
                libtoxcore-dev \
                libvpx-dev \
                libx11-dev \
                pkg-config
        elif command -v pacman >/dev/null 2>&1; then
            run_as_root pacman -Sy --needed \
                base-devel \
                curl \
                freealut \
                libconfig \
                libnotify \
                libvpx \
                ncurses \
                openal \
                pkgconf \
                qrencode \
                toxcore \
                libx11
        else
            fail "distribuzione Linux non supportata automaticamente: installa le dipendenze elencate in INSTALL.md e compila con 'make ENABLE_RELEASE=1'"
        fi
        ;;
    *)
        fail "sistema operativo non supportato: $(uname -s)"
        ;;
esac

make -C "$ROOT_DIR" clean
make -C "$ROOT_DIR" -j"$JOBS" ENABLE_RELEASE=1 DISABLE_X11=1 DISABLE_VI=1
if [ -n "$INSTALL_PREFIX" ]; then
    make -C "$ROOT_DIR" install ENABLE_RELEASE=1 PREFIX="$INSTALL_PREFIX"
else
    run_as_root make -C "$ROOT_DIR" install ENABLE_RELEASE=1
fi

printf '\nNexonChat è stato installato. Puoi avviarlo con: nexonchat, nexon oppure chat\n'
