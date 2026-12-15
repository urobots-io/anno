#!/bin/bash
# Adds anno to the application menu of the current user (Linux).
# Wayland desktops also need this entry to show the anno icon in the dock.
#
# install_desktop_entry.sh <path to the anno binary>
# install_desktop_entry.sh --remove
set -e

DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
# the name must match QGuiApplication::setDesktopFileName in main.cpp
DESKTOP_FILE="$DATA_DIR/applications/anno.desktop"
ICON_FILE="$DATA_DIR/icons/hicolor/256x256/apps/anno.png"

if [ "$1" = "--remove" ]; then
    rm -f "$DESKTOP_FILE" "$ICON_FILE"
    echo "Removed $DESKTOP_FILE and $ICON_FILE"
    exit 0
fi

if [ ! -f "$1" ] || [ ! -x "$1" ]; then
    echo "Usage: $0 <path to the anno binary> | --remove" >&2
    exit 1
fi

BINARY=$(realpath "$1")
SOURCE_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

mkdir -p "$(dirname "$DESKTOP_FILE")" "$(dirname "$ICON_FILE")"
cp "$SOURCE_DIR/Resources/anno.png" "$ICON_FILE"
cat > "$DESKTOP_FILE" <<END
[Desktop Entry]
Type=Application
Name=anno
Comment=Label images and videos
Exec="$BINARY"
Icon=anno
Terminal=false
Categories=Graphics;
StartupWMClass=anno
END
echo "Installed $DESKTOP_FILE"
