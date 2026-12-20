#!/bin/sh
# Supports an extracted archive, an offline complete bundle and curl | sh.
zenox_setup() (
    set -eu
    case "$(uname -s)-$(uname -m)" in
        Linux-aarch64|Linux-arm64|Android-aarch64|Android-arm64) platform=termux-arm64;;
        Linux-x86_64) platform=linux-x64;;
        Darwin-arm64|Darwin-x86_64) platform=macos-universal;;
        *) echo 'Supported systems include Android Termux ARM64, Linux ARM64, Linux x86-64 and macOS on Apple Silicon or Intel.' >&2; exit 1;;
    esac
    repo=ExnonArch/Zenox
    name=zenox-$platform.tar.gz
    # Check the complete layout before an existing installation can be modified.
    install_suite() {
        payload=$1
        shift
        if [ "$platform" = termux-arm64 ]; then
            for path in bin/zenox bin/zenox-stage2 install.sh docs/CERTIFICATION.md proofs/run_all_proofs.znx packages/geo/zenox-pkg.toml; do
                test -s "$payload/$path" || { echo "Incomplete ARM64 package" >&2; return 1; }
            done
            case "${PREFIX:-} $(uname -o 2>/dev/null || :)" in
                *com.termux*|*Android*) export ZENOX_TERMUX=1;;
            esac
            sh "$payload/install.sh" --yes "$@"
            return
        fi
        for path in bin/zenox bin/znx bin/rkm bin/zenox-stage2 bin/zenox-uninstall \
                bin/zenox-shell bin/zenox-studio bin/zenox-notebooks bin/zenox-docs \
                bin/zenox-manager bin/zenox-playground install.sh \
                share/zenox/playground/index.html share/zenox/playground/zenox.wasm \
                share/zenox/playground/styles.css share/zenox/playground/playground.bundle.js \
                share/zenox/docs/ZENOX_COMPLETE_GUIDE.md share/zenox/docs/ZENOX_COMPLETE_GUIDE.html \
                share/zenox/docs/ECOSYSTEM.md share/zenox/docs/CERTIFICATION.md \
                share/zenox/docs/llms.txt share/zenox/docs/llms-full.txt; do
            test -s "$payload/$path" || { echo "Incomplete Zenox suite: $path" >&2; return 1; }
        done
        sh "$payload/install.sh" --yes "$@"
    }
    tmp=$(mktemp -d)
    trap 'rm -rf -- "$tmp"' EXIT
    case "$0" in
        *get_zenox.sh) src=$(CDPATH='' cd -P "$(dirname "$0")" && pwd);;
        *) src=$tmp;;
    esac
    if [ -s "$src/bin/zenox" ] && [ -s "$src/install.sh" ]; then
        install_suite "$src" "$@"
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
    install_suite "$tmp/release" "$@"
)
zenox_setup "$@"
