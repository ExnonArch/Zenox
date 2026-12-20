# syntax=docker/dockerfile:1.7
FROM --platform=$BUILDPLATFORM debian:bookworm-slim AS download
ARG TARGETARCH
WORKDIR /stage
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl jq openssl
COPY .devcontainer/SHA3-256.txt checksums
RUN --mount=type=secret,id=github_token <<'SH'
set -eu
case "$TARGETARCH" in
  amd64) archive=zenox-linux-x64.tar.gz; member=./bin/zenox ;;
  arm64) archive=zenox-termux-arm64.tar.gz; member=bin/zenox ;;
  *) exit 2 ;;
esac
github() {
  if test -s /run/secrets/github_token; then
    printf 'Authorization: Bearer %s\n' "$(cat /run/secrets/github_token)" | curl -qfsSL --proto '=https' --proto-redir '=https' -H @- "$@"
  else
    curl -qfsSL --proto '=https' --proto-redir '=https' "$@"
  fi
}
github https://api.github.com/repos/ExnonArch/Zenox/releases/tags/v1.6.2 -o release.json
for file in "$archive" vscode-zenox-1.6.2.vsix; do
  asset="$(jq -er --arg file "$file" '.assets[] | select(.name==$file) | .id | numbers' release.json)"
  github -H "Accept: application/octet-stream" "https://api.github.com/repos/ExnonArch/Zenox/releases/assets/$asset" -o "$file"
  expected="$(awk -v f="$file" '$2==f {print $1}' checksums)"
  test "$(openssl dgst -sha3-256 -r "$file" | cut -d' ' -f1)" = "$expected"
done
tar -xzOf "$archive" "$member" > zenox
chmod 755 zenox
SH
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libgcc-s1 libstdc++6 && rm -rf /var/lib/apt/lists/* && useradd -m -u 10001 zenox
COPY --from=download /stage/zenox /usr/local/bin/zenox
COPY --from=download /stage/vscode-zenox-1.6.2.vsix /opt/zenox/vscode-zenox.vsix
WORKDIR /opt/zenox
COPY packages/ packages/
COPY proofs/ proofs/
COPY --chown=zenox:zenox learning/ learning/
COPY examples/flagships/ examples/flagships/
COPY --chown=zenox:zenox software/ software/
RUN mkdir -p /usr/local/share && ln -s /opt/zenox /usr/local/share/zenox
USER zenox
RUN test "$(zenox --version)" = 'Zenox 1.6.2' && test "$(find packages -name zenox-pkg.toml | wc -l)" -eq 24 && test "$(find learning -name '*.znx' | wc -l)" -ge 354 && zenox run software/sovereign_trade_erp/main.znx -- help
CMD ["zenox","start"]
