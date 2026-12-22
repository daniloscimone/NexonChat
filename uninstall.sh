#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PREFIX=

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
        command -v brew >/dev/null 2>&1 || fail "Homebrew non trovato"
        PREFIX=$(brew --prefix)
        make -C "$ROOT_DIR" uninstall ENABLE_RELEASE=1 PREFIX="$PREFIX"
        ;;
    Linux)
        PREFIX=${PREFIX:-/usr/local}
        run_as_root make -C "$ROOT_DIR" uninstall ENABLE_RELEASE=1 PREFIX="$PREFIX"
        ;;
    *)
        fail "sistema operativo non supportato: $(uname -s)"
        ;;
esac

printf '\nNexonChat è stato disinstallato. I profili Tox e i log personali non vengono eliminati.\n'
