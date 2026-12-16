#!/bin/sh
set -eu

REPO="${TESSERA_REPO:-Vs153698/tessera-releases}"
VERSION="${TESSERA_VERSION:-latest}"
INSTALL_DIR="${TESSERA_INSTALL_DIR:-$HOME/.local/bin}"
SHARE_DIR="${TESSERA_SHARE_DIR:-$HOME/.local/share/tessera}"

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "error: required command '$1' was not found" >&2
    exit 1
  fi
}

need_cmd curl
need_cmd tar

OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
  Darwin)
    case "$ARCH" in
      arm64|aarch64) TARGET="aarch64-apple-darwin" ;;
      x86_64)        TARGET="x86_64-apple-darwin" ;;
      *) echo "error: unsupported macOS architecture: $ARCH" >&2; exit 1 ;;
    esac
    ;;
  Linux)
    case "$ARCH" in
      x86_64|amd64)  TARGET="x86_64-unknown-linux-gnu" ;;
      *) echo "error: unsupported Linux architecture: $ARCH" >&2; exit 1 ;;
    esac
    ;;
  *)
    echo "error: unsupported OS '$OS'. On Windows, install via winget or download the .exe from https://github.com/${REPO}/releases/latest" >&2
    exit 1
    ;;
esac

ASSET="tessera-${TARGET}.tar.gz"
if [ "$VERSION" = "latest" ]; then
  BASE_URL="https://github.com/${REPO}/releases/latest/download"
else
  case "$VERSION" in
    v*) TAG="$VERSION" ;;
    *)  TAG="v$VERSION" ;;
  esac
  BASE_URL="https://github.com/${REPO}/releases/download/${TAG}"
fi

TMPDIR_WORK="$(mktemp -d)"
cleanup() {
  rm -rf "$TMPDIR_WORK"
}
trap cleanup EXIT INT TERM

echo "Downloading Tessera (${TARGET}) from ${BASE_URL}/${ASSET}..."
if ! curl -fsSL "${BASE_URL}/${ASSET}" -o "${TMPDIR_WORK}/${ASSET}"; then
  echo "error: could not download ${ASSET}. Verify a release is published at https://github.com/${REPO}/releases" >&2
  exit 1
fi

if curl -fsSL "${BASE_URL}/${ASSET}.sha256" -o "${TMPDIR_WORK}/${ASSET}.sha256" 2>/dev/null; then
  EXPECTED="$(awk '{print $1}' "${TMPDIR_WORK}/${ASSET}.sha256")"
  ACTUAL=""
  if command -v sha256sum >/dev/null 2>&1; then
    ACTUAL="$(sha256sum "${TMPDIR_WORK}/${ASSET}" | awk '{print $1}')"
  elif command -v shasum >/dev/null 2>&1; then
    ACTUAL="$(shasum -a 256 "${TMPDIR_WORK}/${ASSET}" | awk '{print $1}')"
  fi
  if [ -n "$ACTUAL" ] && [ -n "$EXPECTED" ] && [ "$ACTUAL" != "$EXPECTED" ]; then
    echo "error: checksum mismatch for ${ASSET}" >&2
    echo "  expected: $EXPECTED" >&2
    echo "  actual:   $ACTUAL" >&2
    exit 1
  fi
fi

tar -xzf "${TMPDIR_WORK}/${ASSET}" -C "$TMPDIR_WORK"

if [ ! -f "${TMPDIR_WORK}/tessera" ]; then
  echo "error: archive did not contain expected 'tessera' binary" >&2
  exit 1
fi

mkdir -p "$INSTALL_DIR" "$SHARE_DIR"
install -m 755 "${TMPDIR_WORK}/tessera" "${INSTALL_DIR}/tessera"

if [ -d "${TMPDIR_WORK}/dist" ]; then
  rm -rf "${SHARE_DIR}/dist"
  cp -R "${TMPDIR_WORK}/dist" "${SHARE_DIR}/dist"
fi
if [ -d "${TMPDIR_WORK}/backend" ]; then
  rm -rf "${SHARE_DIR}/backend"
  cp -R "${TMPDIR_WORK}/backend" "${SHARE_DIR}/backend"
fi
if [ -d "${TMPDIR_WORK}/scripts" ]; then
  rm -rf "${SHARE_DIR}/scripts"
  cp -R "${TMPDIR_WORK}/scripts" "${SHARE_DIR}/scripts"
fi

echo "Installed Tessera to ${INSTALL_DIR}/tessera"
case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) ;;
  *)
    echo ""
    echo "Add ${INSTALL_DIR} to your PATH to run 'tessera' anywhere:"
    echo "  export PATH=\"${INSTALL_DIR}:\$PATH\""
    ;;
esac

if [ -x "${INSTALL_DIR}/tessera" ]; then
  "${INSTALL_DIR}/tessera" --version || true
fi
echo "Run 'tessera' in any folder to open Tessera in your browser."
