#!/usr/bin/env bash
set -euo pipefail

VERSION="3.1.0"

case "$(uname -s)-$(uname -m)" in
  Darwin-arm64)
    OS="darwin"
    ARCH="arm64"
    EXPECTED_SHA256="930459d98e3006c5d1db3758971975f080d2e49600415a48c856d95f023f52e4"
    ;;
  Darwin-x86_64)
    OS="darwin"
    ARCH="amd64"
    EXPECTED_SHA256="577a2c74be1db0b5051e024729a4c13ed2502eeb9cd6c3e703c5f6d57ba8cfcc"
    ;;
  Linux-x86_64)
    OS="linux"
    ARCH="amd64"
    EXPECTED_SHA256="158fc62366da34cf3461e2b606ca64026c62bbc1c85b2e4b97d31a64ed9a13e9"
    ;;
  Linux-aarch64 | Linux-arm64)
    OS="linux"
    ARCH="arm64"
    EXPECTED_SHA256="e0adaa491c40591e6220c27c305124bcf9dde8d0c8dfd9264965a92e7b893156"
    ;;
  *)
    echo "Unsupported platform: $(uname -s) $(uname -m)" >&2
    exit 1
    ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

ARCHIVE="$TMP_DIR/arbitre.tar.gz"
URL="https://github.com/jdx/arbitre/releases/download/v${VERSION}/arbitre_${VERSION}_${OS}_${ARCH}.tar.gz"

curl -fsSL --retry 3 "$URL" -o "$ARCHIVE"

if command -v sha256sum >/dev/null 2>&1; then
  ACTUAL_SHA256="$(sha256sum "$ARCHIVE" | awk '{print $1}')"
else
  ACTUAL_SHA256="$(shasum -a 256 "$ARCHIVE" | awk '{print $1}')"
fi

if [ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]; then
  echo "Checksum mismatch for $URL" >&2
  echo "expected: $EXPECTED_SHA256" >&2
  echo "actual:   $ACTUAL_SHA256" >&2
  exit 1
fi

tar -xzf "$ARCHIVE" -C "$TMP_DIR" arbitre
cd "$ROOT"
"$TMP_DIR/arbitre" "$@"
