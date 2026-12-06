#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd -P)"
INSTALL_DIR="$HOME/.leo-hacks"
BIN_DIR="${PREFIX:-/data/data/com.termux/files/usr}/bin"
VERSION_FILE="$ROOT_DIR/VERSION"

echo "======================================"
echo "       LEO-HACKS INSTALLER"
echo "======================================"

if [ ! -f "$VERSION_FILE" ] || [ ! -d "$ROOT_DIR/bin" ]; then
    echo "[ERROR] Package files are incomplete."
    exit 1
fi

VERSION="$(tr -d '[:space:]' < "$VERSION_FILE")"

if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "[ERROR] Invalid package version."
    exit 1
fi

if [ -L "$INSTALL_DIR" ]; then
    echo "[ERROR] Installation directory is a symlink."
    exit 1
fi

mkdir -p "$BIN_DIR"

if [ -d "$INSTALL_DIR" ]; then
    BACKUP_DIR="$HOME/.leo-hacks-backup-$(date +%Y%m%d-%H%M%S)"
    count=1

    while [ -e "$BACKUP_DIR" ]; do
        BACKUP_DIR="$HOME/.leo-hacks-backup-$(date +%Y%m%d-%H%M%S)-$count"
        count=$((count + 1))
    done

    echo "[BACKUP] Saving existing installation..."
    cp -a "$INSTALL_DIR" "$BACKUP_DIR"
    echo "[BACKUP] Saved to: $BACKUP_DIR"
fi

mkdir -p "$INSTALL_DIR/bin" "$INSTALL_DIR/docs"

echo "[INSTALL] Updating official commands..."

for file in "$ROOT_DIR"/bin/*; do
    [ -f "$file" ] || continue
    [ ! -L "$file" ] || {
        echo "[ERROR] Unexpected package symlink."
        exit 1
    }

    name="$(basename "$file")"
    cp "$file" "$INSTALL_DIR/bin/$name"
    chmod 700 "$INSTALL_DIR/bin/$name"
    echo "[UPDATED] $name"
done

if [ -d "$ROOT_DIR/docs" ]; then
    for file in "$ROOT_DIR"/docs/*; do
        [ -f "$file" ] || continue
        name="$(basename "$file")"
        cp "$file" "$INSTALL_DIR/docs/$name"
    done
fi

cp "$VERSION_FILE" "$INSTALL_DIR/VERSION"
chmod 600 "$INSTALL_DIR/VERSION"

echo ""
echo "===== COMMAND LINKS ====="

for file in "$INSTALL_DIR"/bin/*; do
    [ -f "$file" ] || continue
    name="$(basename "$file")"
    target="$BIN_DIR/$name"

    if [ -L "$target" ]; then
        current="$(readlink "$target")"
        if [ "$current" = "$INSTALL_DIR/bin/$name" ]; then
            echo "[OK] $name"
        else
            echo "[PRESERVED] Different existing link: $name"
        fi
    elif [ -e "$target" ]; then
        echo "[PRESERVED] Existing user command: $name"
    else
        ln -s "$INSTALL_DIR/bin/$name" "$target"
        echo "[ADDED] $name"
    fi
done

echo ""
echo "======================================"
echo "LEO-HACKS installation completed."
echo "Package version: $VERSION"
echo "Location: $INSTALL_DIR"
echo "Existing shell configuration preserved."
echo "======================================"
echo "Run: leohelp"
