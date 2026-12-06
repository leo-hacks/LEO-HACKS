#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

REPO="https://codeload.github.com/leo-hacks/LEO-HACKS/tar.gz/refs/heads/main"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "===== LEO-HACKS ONLINE INSTALLER ====="

for cmd in curl tar; do
    command -v "$cmd" >/dev/null 2>&1 || {
        echo "[ERROR] Missing command: $cmd"
        exit 1
    }
done

echo "[1/3] Downloading package..."
curl -fLsS --connect-timeout 15 --max-time 120 "$REPO" -o "$TMP/package.tar.gz"

echo "[2/3] Checking archive..."
tar -tzf "$TMP/package.tar.gz" > "$TMP/files.txt"

while IFS= read -r entry; do
    case "$entry" in
        /*|../*|*/../*|*/..|..)
            echo "[ERROR] Unsafe archive path."
            exit 1
            ;;
    esac
done < "$TMP/files.txt"

tar -xzf "$TMP/package.tar.gz" -C "$TMP"

shopt -s nullglob
PACKAGES=("$TMP"/LEO-HACKS-*)
shopt -u nullglob

if [ "${#PACKAGES[@]}" -ne 1 ] || [ ! -f "${PACKAGES[0]}/install.sh" ]; then
    echo "[ERROR] Invalid package structure."
    exit 1
fi

echo "[3/3] Starting installation..."
bash "${PACKAGES[0]}/install.sh"
