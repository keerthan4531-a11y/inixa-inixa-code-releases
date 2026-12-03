#!/usr/bin/env sh
# INIXA Code Unix Installer (macOS / Linux)
# Usage: curl -fsSL https://raw.githubusercontent.com/keerthan4531-a11y/inixa-inixa-code-releases/main/install.sh | sh

set -e

REPO="${INIXA_REPO:-keerthan4531-a11y/inixa-inixa-code-releases}"
OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

case "$ARCH" in
  x86_64|amd64) ARCH="x64" ;;
  arm64|aarch64) ARCH="arm64" ;;
  *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
esac

ASSET="inixa-${OS}-${ARCH}"
URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"
INSTALL_DIR="$HOME/.inixa/bin"

mkdir -p "$INSTALL_DIR"
echo "Downloading INIXA Code (${OS}-${ARCH})..."
curl -fsSL "$URL" -o "${INSTALL_DIR}/inixa"
chmod +x "${INSTALL_DIR}/inixa"

echo ""
echo "Installed to ${INSTALL_DIR}/inixa"
echo "Add to PATH if needed: export PATH=\"\$HOME/.inixa/bin:\$PATH\""
echo "Run: inixa"
