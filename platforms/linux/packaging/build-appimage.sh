#!/bin/bash
# AppImage Builder

set -e

VERSION="1.0.0"
APPIMAGE_NAME="BugBountyHunter-${VERSION}-x86_64.AppImage"
APPIMAGE_DIR="appimage"

# Create AppImage structure
mkdir -p $APPIMAGE_DIR/usr/bin
mkdir -p $APPIMAGE_DIR/usr/share/applications
mkdir -p $APPIMAGE_DIR/usr/share/icons/hicolor/256x256/apps

# Copy files
cp ../../build/BugBountyHunter $APPIMAGE_DIR/usr/bin/bugbounty-hunter
cp ../../bugbounty-hunter.desktop $APPIMAGE_DIR/usr/share/applications/
# cp icon.png $APPIMAGE_DIR/usr/share/icons/hicolor/256x256/apps/

# Create AppRun
cat > $APPIMAGE_DIR/AppRun << 'EOF'
#!/bin/bash
HERE="$(dirname "$(readlink -f "${0}")")"
exec "${HERE}/usr/bin/bugbounty-hunter" "$@"
EOF
chmod +x $APPIMAGE_DIR/AppRun

# Create .DirIcon (symlink to icon)
# ln -s usr/share/icons/hicolor/256x256/apps/icon.png $APPIMAGE_DIR/.DirIcon

# Download appimagetool if not present
if [ ! -f appimagetool ]; then
    wget https://github.com/AppImage/AppImageKit/releases/download/continuous/appimagetool-x86_64.AppImage -O appimagetool
    chmod +x appimagetool
fi

# Build AppImage
./appimagetool $APPIMAGE_DIR $APPIMAGE_NAME

echo "AppImage created: $APPIMAGE_NAME"

