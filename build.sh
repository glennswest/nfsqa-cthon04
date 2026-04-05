#!/bin/bash
set -euo pipefail

UPSTREAM_REPO="https://github.com/phdeniel/cthon04.git"
PKG_NAME="nfsqa-cthon04"
BUILD_DIR="$(mktemp -d)"

echo "==> Cloning cthon04 upstream..."
git clone --depth 1 "$UPSTREAM_REPO" "$BUILD_DIR/$PKG_NAME"

echo "==> Copying debian packaging..."
cp -a debian "$BUILD_DIR/$PKG_NAME/"
cp bin/nfsqa-cthon04-run "$BUILD_DIR/"

echo "==> Building .deb..."
cd "$BUILD_DIR/$PKG_NAME"
dpkg-buildpackage -us -uc -b

echo "==> Copying .deb to output..."
cp "$BUILD_DIR"/${PKG_NAME}_*.deb "$(dirname "$0")/"

echo "==> Cleaning up..."
rm -rf "$BUILD_DIR"

echo "==> Done. Package:"
ls -la "$(dirname "$0")"/${PKG_NAME}_*.deb
