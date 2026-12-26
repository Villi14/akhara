#!/usr/bin/env bash
# Linux AppImage of Akhara, after Maharajah_ui's tool/build_appimage.sh: flutter build
# linux (which also builds the akhara CLI into bundle/bin, see linux/CMakeLists.txt),
# then linuxdeploy. Run in ui/ on Linux; clang 19+ first in PATH (std::expected).
# Output: build/appimage/Akhara-x86_64.AppImage
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/build/linux_appimage"
APPDIR="$BUILD_DIR/AppDir"
OUTPUT_DIR="$ROOT_DIR/build/appimage"
ARCH="${ARCH:-$(uname -m)}"

mkdir -p "$BUILD_DIR" "$OUTPUT_DIR"
cd "$ROOT_DIR"

if [[ "${SKIP_FLUTTER_BUILD:-}" != 1 ]]; then
  flutter build linux --release
fi
FLUTTER_ARCH=$([[ "$ARCH" == aarch64 ]] && echo arm64 || echo x64)
BUNDLE_PATH="$ROOT_DIR/build/linux/$FLUTTER_ARCH/release/bundle"
for program in akhara akhara_sparring; do
  [[ -x "$BUNDLE_PATH/bin/$program" ]] || { echo "error: $BUNDLE_PATH/bin/$program missing" >&2; exit 1; }
done

rm -rf "$APPDIR"
mkdir -p "$APPDIR/usr/bin" "$APPDIR/usr/lib/akhara" "$APPDIR/usr/share/applications" \
  "$APPDIR/usr/share/icons/hicolor/512x512/apps"

# The whole bundle in one directory: akhara (the app), bin/akhara (the CLI), lib/, data/.
cp -r "$BUNDLE_PATH"/* "$APPDIR/usr/lib/akhara/"

# Entry point. It does not change directory: engine paths typed relative to where the
# AppImage was started keep working, and the bundle's rpath finds lib/.
cat > "$APPDIR/usr/bin/akhara_launcher" <<'EOF'
#!/bin/bash
HERE=$(dirname "$(readlink -f "$0")")
exec "$HERE/../lib/akhara/akhara" "$@"
EOF
chmod +x "$APPDIR/usr/bin/akhara_launcher"

cp "$ROOT_DIR/linux/runner/akhara.desktop" "$APPDIR/usr/share/applications/akhara.desktop"
cp "$ROOT_DIR/assets/icon/icon.png" "$APPDIR/usr/share/icons/hicolor/512x512/apps/akhara.png"

cd "$BUILD_DIR"
LINUXDEPLOY="linuxdeploy-$ARCH.AppImage"
if [[ ! -f "$LINUXDEPLOY" ]]; then
  wget -q "https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/$LINUXDEPLOY"
  chmod +x "$LINUXDEPLOY"
fi

export ARCH
export LD_LIBRARY_PATH="$BUNDLE_PATH/lib:${LD_LIBRARY_PATH:-}"
# no FUSE needed (containers, CI)
export APPIMAGE_EXTRACT_AND_RUN=1
rm -f ./Akhara*.AppImage
"./$LINUXDEPLOY" \
  --appdir "$APPDIR" \
  --executable "$APPDIR/usr/lib/akhara/akhara" \
  --desktop-file "$APPDIR/usr/share/applications/akhara.desktop" \
  --output appimage

mv Akhara*.AppImage "$OUTPUT_DIR/Akhara-$ARCH.AppImage"
echo "$OUTPUT_DIR/Akhara-$ARCH.AppImage"
