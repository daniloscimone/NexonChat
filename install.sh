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
        brew install toxcore curl qrencode openal-soft freealut libconfig libpng libnotify pkgconf
        INSTALL_PREFIX=$(brew --prefix)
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

make -C "$ROOT_DIR" -j"$JOBS" ENABLE_RELEASE=1
if [ -n "$INSTALL_PREFIX" ]; then
    make -C "$ROOT_DIR" install ENABLE_RELEASE=1 PREFIX="$INSTALL_PREFIX"
else
    run_as_root make -C "$ROOT_DIR" install ENABLE_RELEASE=1
fi

printf '\nNexonChat è stato installato. Avvialo con: nexonchat\n'
