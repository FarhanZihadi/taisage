#!/usr/bin/env bash
set -euo pipefail

VERSION="${TAISAGE_VERSION:-v0.1.0}"
REPO="taikoris/taisage"
TARBALL_URL="https://github.com/${REPO}/releases/download/${VERSION}/taisage-${VERSION}.tar.gz"
INSTALL_DIR="${HOME}/.local/share/taisage"
BIN_DIR="${HOME}/.local/bin"

if ! command -v node >/dev/null 2>&1; then
  echo "Error: Node.js >= 22.0.0 is required." >&2
  exit 1
fi

NODE_MAJOR="$(node -p "process.versions.node.split('.')[0]")"
if [ "${NODE_MAJOR}" -lt 22 ]; then
  echo "Error: Found Node.js v$(node -v); Node.js >= 22.0.0 is required." >&2
  exit 1
fi

TMP_ARCHIVE="$(mktemp /tmp/taisage.XXXXXX.tar.gz)"
trap 'rm -f "${TMP_ARCHIVE}"' EXIT

echo "Downloading Taisage CLI (${VERSION})..."
curl -fsSL "${TARBALL_URL}" -o "${TMP_ARCHIVE}"

rm -rf "${INSTALL_DIR}"
mkdir -p "${INSTALL_DIR}" "${BIN_DIR}"
tar -xzf "${TMP_ARCHIVE}" -C "${INSTALL_DIR}"
chmod +x "${INSTALL_DIR}/taisage.mjs"

ln -sf "${INSTALL_DIR}/taisage.mjs" "${BIN_DIR}/taisage"
ln -sf "${INSTALL_DIR}/taisage.mjs" "${BIN_DIR}/taisage-cli"

echo "Installed taisage and taisage-cli to ${BIN_DIR}"
if [[ ":${PATH}:" != *":${BIN_DIR}:"* ]]; then
  echo "Add ${BIN_DIR} to your PATH: export PATH=\"${BIN_DIR}:\$PATH\""
fi
echo "Run 'taisage --help' or 'taisage' to get started."
