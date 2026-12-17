#!/bin/sh
# Supports an extracted archive, an offline complete bundle and curl | sh.
zenox_setup() (
    set -eu
    case "$(uname -s)-$(uname -m)" in
        Linux-x86_64) platform=linux-x64;;
        Darwin-arm64|Darwin-x86_64) platform=macos-universal;;
        *) echo 'Supported systems are Linux x86-64 and macOS on Apple Silicon or Intel.' >&2; exit 1;;
    esac
    repo=ExnonArch/Zenox
    name=zenox-$platform.tar.gz
    tmp=$(mktemp -d)
    trap 'rm -rf -- "$tmp"' EXIT
    case "$0" in
        *get_zenox.sh) src=$(CDPATH='' cd -P "$(dirname "$0")" && pwd);;
        *) src=$tmp;;
    esac
    if [ -s "$src/bin/zenox" ] && [ -s "$src/install.sh" ]; then
        sh "$src/install.sh" --yes "$@"
        exit
    fi
    if [ -f "$src/../dist/$name" ]; then src=$src/../dist; fi
    if [ ! -f "$src/$name" ]; then
        if command -v gh >/dev/null && gh release download --repo "$repo" --dir "$tmp" -p "$name" -p SHA3-256.txt; then :
        else
            for item in "$name" SHA3-256.txt; do
                curl -fsSL --proto '=https' --proto-redir '=https' "https://github.com/$repo/releases/latest/download/$item" -o "$tmp/$item" || {
                    echo 'Private release unavailable. Sign in using gh auth login.' >&2; exit 1; }
            done
        fi
        src=$tmp
    fi
    expected=$(awk -v n="$name" '$2==n {print $1}' "$src/SHA3-256.txt")
    if hex=$(openssl dgst -sha3-256 "$src/$name" 2>/dev/null); then actual=$(printf '%s\n' "$hex" | awk '{print $NF}')
    elif command -v python3 >/dev/null; then
        actual=$(python3 -c 'import hashlib,sys;print(hashlib.sha3_256(open(sys.argv[1],"rb").read()).hexdigest())' "$src/$name")
    else echo 'A SHA3-capable OpenSSL or Python 3 is required.' >&2; exit 1; fi
    if [ "$(printf %s "$expected" | wc -c)" -ne 64 ] || [ "$actual" != "$expected" ]; then echo 'SHA3-256 mismatch. Installation cancelled.' >&2; exit 1; fi
    mkdir "$tmp/release"
    tar -xzf "$src/$name" -C "$tmp/release"
    test -s "$tmp/release/share/zenox/playground/playground.bundle.js"
    sh "$tmp/release/install.sh" --yes "$@"
)
zenox_setup "$@"
