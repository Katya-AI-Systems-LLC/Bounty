#!/bin/bash
# DEB Package Builder

set -e

VERSION="1.0.0"
PACKAGE_NAME="bugbounty-hunter"
DEB_DIR="deb-package"

# Create DEB structure
mkdir -p $DEB_DIR/DEBIAN
mkdir -p $DEB_DIR/usr/bin
mkdir -p $DEB_DIR/usr/share/applications
mkdir -p $DEB_DIR/usr/share/icons/hicolor/256x256/apps

# Copy files
cp ../../build/BugBountyHunter $DEB_DIR/usr/bin/bugbounty-hunter
cp ../../bugbounty-hunter.desktop $DEB_DIR/usr/share/applications/
# cp icon.png $DEB_DIR/usr/share/icons/hicolor/256x256/apps/

# Create control file
cat > $DEB_DIR/DEBIAN/control << EOF
Package: $PACKAGE_NAME
Version: $VERSION
Section: utils
Priority: optional
Architecture: amd64
Maintainer: Bug Bounty Hunter Team <dev@bugbountyhunter.com>
Description: Cross-platform bug hunting, OSINT, and bug bounty management application
 Bug Bounty Hunter is a comprehensive application for managing bug bounty programs,
 conducting OSINT research, and tracking security vulnerabilities.
EOF

# Build package
dpkg-deb --build $DEB_DIR ${PACKAGE_NAME}_${VERSION}_amd64.deb

echo "DEB package created: ${PACKAGE_NAME}_${VERSION}_amd64.deb"

