#!/bin/bash
# Builds e-Sword-x86_64.AppImage from this repo.
# Everything bundled is open source (Wine, winetricks, cabextract).
# e-Sword and Windows Media Player 11 are NOT bundled; the AppImage
# downloads them on the user's machine from their official sources.
#
# Usage:  ./build.sh
# Needs:  curl, tar, xz, and cabextract installed on the build machine.

set -euo pipefail

WINE_VERSION="${WINE_VERSION:-11.23}"
WINE_URL="https://github.com/Kron4ek/Wine-Builds/releases/download/${WINE_VERSION}/wine-${WINE_VERSION}-amd64-wow64.tar.xz"
WINETRICKS_URL="https://raw.githubusercontent.com/Winetricks/winetricks/master/src/winetricks"
APPIMAGETOOL_URL="https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"

cd "$(dirname "$(readlink -f "$0")")"
OUT="build"
DL="$OUT/downloads"
APPDIR="$OUT/AppDir"

echo "==> Preparing build folder"
rm -rf "$APPDIR"
mkdir -p "$APPDIR/bin" "$DL"

fetch() {  # fetch URL FILE  (reuses earlier downloads)
  if [ ! -s "$2" ]; then
    echo "==> Downloading $1"
    curl -fL --retry 3 -o "$2.part" "$1"
    mv "$2.part" "$2"
  fi
}

# --- Wine (portable wow64 build, no 32-bit host libraries needed) ---
fetch "$WINE_URL" "$DL/wine-${WINE_VERSION}.tar.xz"
echo "==> Extracting Wine ${WINE_VERSION}"
rm -rf "$OUT/wine-${WINE_VERSION}-amd64-wow64"
tar -xf "$DL/wine-${WINE_VERSION}.tar.xz" -C "$OUT"
mv "$OUT/wine-${WINE_VERSION}-amd64-wow64" "$APPDIR/wine"

# --- winetricks ---
fetch "$WINETRICKS_URL" "$DL/winetricks"
cp "$DL/winetricks" "$APPDIR/bin/winetricks"
chmod +x "$APPDIR/bin/winetricks"

# --- cabextract (needed by winetricks for wmp11) ---
CABEXTRACT="$(command -v cabextract || true)"
if [ -z "$CABEXTRACT" ]; then
  echo "ERROR: cabextract is not installed on this machine."
  echo "Install it (e.g. 'brew install cabextract', 'sudo dnf install cabextract',"
  echo "or 'sudo apt install cabextract') and run ./build.sh again."
  exit 1
fi
if ldd "$CABEXTRACT" | grep -vqE 'linux-vdso|libc\.so|ld-linux'; then
  echo "WARNING: $CABEXTRACT links to libraries other than libc:"
  ldd "$CABEXTRACT"
  echo "The AppImage may not run on other distros. Continuing anyway."
fi
cp "$CABEXTRACT" "$APPDIR/bin/cabextract"
chmod +x "$APPDIR/bin/cabextract"

# --- launcher, desktop entry, icon, notices ---
cp AppRun "$APPDIR/AppRun"
chmod +x "$APPDIR/AppRun"
cp e-sword.desktop "$APPDIR/"
cp esword-appimage.svg "$APPDIR/"
mkdir -p "$APPDIR/usr/share/doc/esword-appimage"
cp README.md THIRD_PARTY.md LICENSE "$APPDIR/usr/share/doc/esword-appimage/"

# --- build the AppImage ---
fetch "$APPIMAGETOOL_URL" "$DL/appimagetool-x86_64.AppImage"
chmod +x "$DL/appimagetool-x86_64.AppImage"
chmod -R a+rX "$APPDIR"

echo "==> Building AppImage"
# APPIMAGE_EXTRACT_AND_RUN avoids needing FUSE on the build machine
APPIMAGE_EXTRACT_AND_RUN=1 ARCH=x86_64 \
  "$DL/appimagetool-x86_64.AppImage" "$APPDIR" "e-Sword-x86_64.AppImage"

echo
echo "Done: $(pwd)/e-Sword-x86_64.AppImage"
