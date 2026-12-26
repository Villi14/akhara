#!/bin/sh
# Xcode build phase of the Runner target (macos/Runner.xcodeproj): builds the akhara CLI
# and Akhara Sparring from ../referee and puts them into Akhara.app/Contents/Resources, where the app looks for
# them (lib/core/akhara_process.dart findAkhara). Needs cmake (Homebrew's is found).
set -eu
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
# Homebrew's flags clash with the referee build (docs/PLAN.md)
unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
REFEREE="$PROJECT_DIR/../../referee"
BUILD="$PROJECT_TEMP_DIR/akhara_cli"
# the app's architectures (both for a universal Release) and minimum macOS
ARCHITECTURES=$(echo "$ARCHS" | tr ' ' ';')
cmake -S "$REFEREE" -B "$BUILD" -DCMAKE_BUILD_TYPE=Release -DAKHARA_BUILD_TESTS=OFF \
  "-DCMAKE_OSX_ARCHITECTURES=$ARCHITECTURES" "-DCMAKE_OSX_DEPLOYMENT_TARGET=$MACOSX_DEPLOYMENT_TARGET" >/dev/null
cmake --build "$BUILD" --target akhara_cli akhara_sparring -j "$(sysctl -n hw.ncpu)"
RESOURCES="$TARGET_BUILD_DIR/$UNLOCALIZED_RESOURCES_FOLDER_PATH"
mkdir -p "$RESOURCES"
cp "$BUILD/akhara" "$BUILD/akhara_sparring" "$RESOURCES/"
# nested code is signed on its own (notarization wants it), with the app's identity
if [ "${CODE_SIGNING_ALLOWED:-NO}" = YES ] && [ -n "${EXPANDED_CODE_SIGN_IDENTITY:-}" ]; then
  codesign --force --options runtime --timestamp=none --sign "$EXPANDED_CODE_SIGN_IDENTITY" \
    "$RESOURCES/akhara" "$RESOURCES/akhara_sparring"
fi
