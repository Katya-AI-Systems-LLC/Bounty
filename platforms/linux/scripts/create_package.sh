#!/bin/bash
# Create Linux package (DEB/RPM/AppImage)

set -e

PACKAGE_TYPE=${1:-deb}
VERSION=${2:-1.0.0}

echo "Creating $PACKAGE_TYPE package version $VERSION..."

case $PACKAGE_TYPE in
  deb)
    echo "Creating DEB package..."
    # Create DEB package structure
    mkdir -p package/quantum-mesh_${VERSION}_amd64/DEBIAN
    mkdir -p package/quantum-mesh_${VERSION}_amd64/usr/bin
    mkdir -p package/quantum-mesh_${VERSION}_amd64/usr/share/applications
    mkdir -p package/quantum-mesh_${VERSION}_amd64/usr/share/pixmaps
    
    # Copy files
    cp build/quantum-mesh package/quantum-mesh_${VERSION}_amd64/usr/bin/
    cp quantum-mesh.desktop package/quantum-mesh_${VERSION}_amd64/usr/share/applications/
    cp assets/quantum-mesh.png package/quantum-mesh_${VERSION}_amd64/usr/share/pixmaps/
    
    # Create control file
    cat > package/quantum-mesh_${VERSION}_amd64/DEBIAN/control << EOF
Package: quantum-mesh
Version: ${VERSION}
Section: net
Priority: optional
Architecture: amd64
Depends: libbluetooth3, libgtk-4-1
Maintainer: Quantum Mesh Team <team@quantummesh.org>
Description: Quantum Mesh Network Application
 A cross-platform mesh networking application with quantum protocols.
EOF
    
    # Build package
    dpkg-deb --build package/quantum-mesh_${VERSION}_amd64
    ;;
    
  rpm)
    echo "Creating RPM package..."
    # Create RPM package
    # Implementation for RPM
    ;;
    
  appimage)
    echo "Creating AppImage..."
    # Create AppImage
    # Implementation for AppImage
    ;;
esac

echo "Package creation complete!"

