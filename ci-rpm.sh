#!/bin/bash
# ci-rpm.sh — Build nfsqa-cthon04 RPM on Fedora runner
set -euo pipefail

SRC="${1:-/build}"
cd "$SRC"

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║       nfsqa-cthon04 RPM Builder                             ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo "  Host:   $(hostname)"
echo "  Date:   $(date)"
echo "  Arch:   $(uname -m)"
echo "  Kernel: $(uname -r)"
echo ""

echo "==> Installing build dependencies..."
dnf install -y rpm-build gcc make glibc-devel git 2>&1 | tail -1

echo "==> Cloning cthon04 upstream..."
TMPDIR=$(mktemp -d)
PKG="nfsqa-cthon04"
VERSION="1.0.0"
git clone --depth 1 https://github.com/phdeniel/cthon04.git "$TMPDIR/$PKG-$VERSION"

mkdir -p "$TMPDIR/$PKG-$VERSION/bin"
cp "$SRC/bin/nfsqa-cthon04-run" "$TMPDIR/$PKG-$VERSION/bin/"

echo "==> Building RPM..."
RPMBUILD="$SRC/dist/rpmbuild"
mkdir -p "$RPMBUILD"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

tar -C "$TMPDIR" -czf "$RPMBUILD/SOURCES/$PKG-$VERSION.tar.gz" "$PKG-$VERSION"
cp "$SRC/nfsqa-cthon04.spec" "$RPMBUILD/SPECS/"

rpmbuild --define "_topdir $RPMBUILD" -bb "$RPMBUILD/SPECS/nfsqa-cthon04.spec"

mkdir -p "$SRC/dist"
find "$RPMBUILD/RPMS" -name "*.rpm" -exec cp {} "$SRC/dist/" \;
rm -rf "$TMPDIR"

echo ""
echo "==> Done. RPMs:"
ls -lh "$SRC/dist/"*.rpm
