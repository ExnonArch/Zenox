#!/bin/sh
# Verify the pinned release before extraction.
set -eu
install_zenox() (
    case "$(uname -s)-$(uname -m)" in
        Linux-x86_64) platform=linux-x64; hash='c3627da543356ff2ae0fbda543eab63c46095aedf8ef49204d7f5af9ad59381d' ;;
        Darwin-arm64|Darwin-x86_64) platform=macos-universal; hash='da751b51fe7394477e98b2576f840fc27841473ced97167a144e158a6d797899' ;;
        *) echo "Use Linux x86-64 or macOS on Apple Silicon or Intel." >&2; exit 1 ;;
    esac
    repo=ExnonArch/Zenox
    tag=v0.3.0
    archive="zenox-$platform.tar.gz"
    dir=$(mktemp -d)
    trap 'rm -rf -- "$dir"' EXIT
    if command -v gh >/dev/null 2>&1 && gh release download "$tag" --repo "$repo" --pattern "$archive" --dir "$dir"; then
        :
    else
        curl --proto '=https' --proto-redir '=https' -fsSL "https://github.com/$repo/releases/download/$tag/$archive" -o "$dir/$archive" || {
            echo 'For private access, sign in with gh auth login first.' >&2
            exit 1
        }
    fi
    if command -v sha256sum >/dev/null 2>&1; then
        actual=$(sha256sum "$dir/$archive")
    else
        actual=$(shasum -a 256 "$dir/$archive")
    fi
    [ "$(echo "$actual" | cut -d ' ' -f1)" = "$hash" ] || { echo "Zenox checksum mismatch" >&2; exit 1; }
    tar -xzf "$dir/$archive" -C "$dir"
    sh "$dir/get_zenox.sh" "$@"
)
install_zenox "$@"
