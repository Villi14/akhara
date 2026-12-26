#!/usr/bin/env bash
# Akhara full test on a clean machine (Linux, macOS, Windows in Git Bash): get every engine
# the tests play (release binaries, or built from source with --build-all), build akhara
# (referee, CLI, Akhara Sparring) and run all of the app's integration tests in the app
# window. What it does, what it needs, and where it was checked: docs/FULL_TEST.md.
#
#   bash tools/full_test.sh [--build-all] [--drafts] [--rebuild] [--skip-build] [--dir=DIR]
#                           [--jobs=N] [--tests=a,b] [--suite=S] [--only=a,b]
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# The engines and the versions the full test was checked with (docs/FULL_TEST.md). Each can
# be moved by its environment variable.
#
# Release binaries (the default):
STOCKFISH_RELEASE="${STOCKFISH_RELEASE:-sf_18}"             # official-stockfish/Stockfish
MAHARAJAH_RELEASE="${MAHARAJAH_RELEASE:-v1.8.1}"            # Villi14/MaharajahCXX
FSF_RELEASE="${FSF_RELEASE:-akhara-2}"                      # Villi14/Fairy-Stockfish (Akhara's fork)
LAB_ENGINES_RELEASE="${LAB_ENGINES_RELEASE:-lab-engines-3}" # Villi14/akhara: Pikafish, Fairy-Max, Sjaak II
# Sources (--build-all, and any engine without a binary for this system):
FSF_URL="${FSF_URL:-https://github.com/Villi14/Fairy-Stockfish.git}"
FSF_REF="${FSF_REF:-}"   # empty: the commit of the referee's submodule
MAHARAJAH_URL="${MAHARAJAH_URL:-https://github.com/Villi14/MaharajahCXX.git}"
MAHARAJAH_REF="${MAHARAJAH_REF:-$MAHARAJAH_RELEASE}"
STOCKFISH_URL="${STOCKFISH_URL:-https://github.com/official-stockfish/Stockfish.git}"
STOCKFISH_REF="${STOCKFISH_REF:-$STOCKFISH_RELEASE}"
PIKAFISH_URL="${PIKAFISH_URL:-https://github.com/official-pikafish/Pikafish.git}"
PIKAFISH_REF="${PIKAFISH_REF:-Pikafish-2026-09-06}"
# its network: the one in the tag's release archive (make fetches master-net, which fits only master)
PIKAFISH_NET_ARCHIVE="${PIKAFISH_NET_ARCHIVE:-https://github.com/official-pikafish/Pikafish/releases/download/Pikafish-2026-09-06/Pikafish.2026-09-06.7z}"
PIKAFISH_NET_SHA256="${PIKAFISH_NET_SHA256:-7d13d73569a9b571ba0eb20cf1596247bc2a42738967e61afef6482b231e900e}"
FAIRYMAX_URL="${FAIRYMAX_URL:-http://hgm.nubati.net/git/fairymax.git}"
FAIRYMAX_REF="${FAIRYMAX_REF:-de2556f0d479db635e21c219260e733d96e00686}"
SJAAK_URL="${SJAAK_URL:-https://deb.debian.org/debian/pool/main/s/sjaakii/sjaakii_1.4.1.orig.tar.gz}"
SJAAK_SHA256="${SJAAK_SHA256:-acd4e76b3f31d19fe83d39a8eb652b11c47b189ff5f9dc4daaeea631dde492d1}"
# always from source: it has no licence, so Akhara's lab-engines release cannot carry it
MICROCHESS_URL="${MICROCHESS_URL:-https://github.com/maksimKorzh/MicroChess.git}"
MICROCHESS_REF="${MICROCHESS_REF:-eb470d4efe8a758f2a0fa8058cc094db400199f7}"

DIR="$(dirname "$REPO")/akhara-deps"
JOBS="$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 4)"
BUILD_ALL=0 DRAFTS=0 REBUILD=0 SKIP_BUILD=0
TESTS="live_game,new_features,start_variants,fsf_variants,lab_suites,lab_cli"
SUITE=all ONLY=""

usage() { sed -n '2,8p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }
for arg in "$@"; do
  case "$arg" in
    --build-all) BUILD_ALL=1 ;;
    --drafts) DRAFTS=1 ;;
    --rebuild) REBUILD=1 ;;
    --skip-build) SKIP_BUILD=1 ;;
    --dir=*) DIR="${arg#--dir=}" ;;
    --jobs=*) JOBS="${arg#--jobs=}" ;;
    --tests=*) TESTS="${arg#--tests=}" ;;
    --suite=*) SUITE="${arg#--suite=}" ;;
    --only=*) ONLY="${arg#--only=}" ;;
    -h|--help) usage; exit 0 ;;
    *) echo "full_test: unknown option $arg" >&2; usage >&2; exit 64 ;;
  esac
done
mkdir -p "$DIR"
DIR="$(cd "$DIR" && pwd)"
ENGINES="$DIR/engines"
DOWNLOADS="$DIR/downloads"
LOGS="$DIR/logs"
mkdir -p "$ENGINES" "$DOWNLOADS" "$LOGS"

step() { printf '\n==> %s\n' "$*"; }
die() { echo "full_test: $*" >&2; exit 1; }

# --- the system ----------------------------------------------------------------------------

# Windows: Git Bash started from the "x64 Native Tools Command Prompt for VS 2022", so that
# cl, cmake and ninja are there (docs/FULL_TEST.md).
EXE=""
case "$(uname -s)" in
  Linux) OS=linux DEVICE=linux ;;
  Darwin) OS=macos DEVICE=macos ;;
  MINGW*|MSYS*|CYGWIN*) OS=windows DEVICE=windows EXE=.exe ;;
  *) die "unsupported system $(uname -s) (see docs/FULL_TEST.md)" ;;
esac

has_avx2() {
  case $OS in
    macos) sysctl -n machdep.cpu.leaf7_features 2>/dev/null | grep -q AVX2 ;;
    *) grep -q -w avx2 /proc/cpuinfo 2>/dev/null && grep -q -w bmi2 /proc/cpuinfo ;;
  esac
}

# The release binaries' name for this system: linux-x64[-avx2], linux-arm64, macos-arm64,
# macos-x64, windows-x64[-avx2]; PLATFORM_BASE without -avx2.
case "$OS/$(uname -m)" in
  linux/x86_64|windows/x86_64) PLATFORM_BASE=$OS-x64; has_avx2 && PLATFORM=$OS-x64-avx2 || PLATFORM=$OS-x64 ;;
  linux/aarch64) PLATFORM=linux-arm64 PLATFORM_BASE=linux-arm64 ;;
  macos/arm64) PLATFORM=macos-arm64 PLATFORM_BASE=macos-arm64 ;;
  macos/x86_64) PLATFORM=macos-x64 PLATFORM_BASE=macos-x64 ;;
  *) PLATFORM=other PLATFORM_BASE=other ;;
esac

# A path as the native tools read it (C:/... on Windows: Dart and the engines are no MSYS programs).
native() { if [[ $OS == windows ]]; then cygpath -m "$1"; else echo "$1"; fi; }

# CMake: Ninja and MSVC on Windows (as CI builds akhara), the default generator elsewhere.
# CC/CXX=cl, or CMake may take a gcc from PATH.
CMAKE_GEN=() CMAKE_ENV=()
[[ $OS == windows ]] && CMAKE_GEN=(-G Ninja) CMAKE_ENV=(env CC=cl CXX=cl)
# The engines built by make (Stockfish's Makefile family): MinGW gcc on Windows.
MAKE_COMP=()
[[ $OS == windows ]] && MAKE_COMP=(COMP=mingw)

check_tools() {
  local missing=() tool
  for tool in git curl tar cmake flutter dart; do
    command -v "$tool" >/dev/null || missing+=("$tool")
  done
  case $OS in
    linux)
      for tool in c++ clang++ ninja pkg-config; do command -v "$tool" >/dev/null || missing+=("$tool"); done
      command -v pkg-config >/dev/null && ! pkg-config --exists gtk+-3.0 && missing+=("gtk+-3.0 (libgtk-3-dev)")
      [[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] ||
        missing+=("a desktop session (DISPLAY or WAYLAND_DISPLAY): the tests open the app window") ;;
    macos) command -v c++ >/dev/null || missing+=("c++ (xcode-select --install)") ;;
    windows)
      for tool in cl ninja cygpath powershell; do command -v "$tool" >/dev/null || missing+=("$tool"); done ;;
  esac
  if ((DRAFTS)); then
    if ! command -v gh >/dev/null; then missing+=("gh, GitHub's CLI (for --drafts)")
    elif ! gh auth status >/dev/null 2>&1; then missing+=("a GitHub login for gh (gh auth login, for --drafts)"); fi
  fi
  if ((BUILD_ALL)); then
    command -v make >/dev/null || missing+=("make (for --build-all)")
    [[ $OS == windows ]] && ! command -v gcc >/dev/null && missing+=("MinGW gcc (for --build-all)")
  fi
  if ((${#missing[@]})); then
    printf 'full_test: missing: %s\n' "${missing[@]}" >&2
    echo "See docs/FULL_TEST.md, \"What the machine needs\"." >&2
    exit 1
  fi
}

# The engines' make ARCH: the fastest that this CPU runs.
engine_arch() {
  if [[ -n "${ENGINE_ARCH:-}" ]]; then echo "$ENGINE_ARCH"; return; fi
  case "$OS/$(uname -m)" in
    macos/arm64) echo apple-silicon ;;
    */x86_64)
      if has_avx2; then echo x86-64-avx2
      elif grep -q -w sse4_1 /proc/cpuinfo 2>/dev/null || [[ $OS == macos ]]; then echo x86-64-sse41-popcnt
      else echo x86-64; fi ;;
    linux/aarch64) echo armv8 ;;
    *) echo general-64 ;;
  esac
}

# --- helpers -------------------------------------------------------------------------------

# fresh NAME STAMP FILE: true when FILE was made from STAMP (nothing to do).
fresh() {
  local stamp_file="$ENGINES/.$1.stamp"
  ((REBUILD == 0)) && [[ -e "$3" && -f "$stamp_file" && "$(cat "$stamp_file")" == "$2" ]]
}
stamp() { echo "$2" > "$ENGINES/.$1.stamp"; }
sha256() { [[ -f "$1" ]] && { command -v sha256sum >/dev/null && sha256sum "$1" || shasum -a 256 "$1"; } | awk '{print $1}'; }

# run_logged NAME CMD...: CMD's output to logs/NAME.log, its tail on failure.
run_logged() {
  local name="$1"; shift
  if ! "$@" >"$LOGS/$name.log" 2>&1; then
    tail -n 40 "$LOGS/$name.log" >&2
    die "$name failed, log: $LOGS/$name.log"
  fi
}

# download NAME URL BINARY: the archive at URL unpacked into engines/NAME; BINARY is the
# engine's path inside it. False (and nothing changed) when the release has no such file.
download() {
  local name="$1" url="$2" binary="$3" file dest="$ENGINES/$1"
  file="$DOWNLOADS/$(basename "$url")"
  if fresh "$name" "$url" "$dest/$binary"; then echo "up to date: $url"; return 0; fi
  if [[ ! -f "$file" ]]; then
    local re='^https://github\.com/([^/]+/[^/]+)/releases/download/([^/]+)/([^/]+)$'
    if ((DRAFTS)) && [[ "$url" =~ $re ]]; then
      # a draft release has no public URL yet: gh fetches its files with the user's login
      gh release download "${BASH_REMATCH[2]}" -R "${BASH_REMATCH[1]}" -p "${BASH_REMATCH[3]}" \
        -O "$file.part" --clobber 2>/dev/null || { rm -f "$file.part"; return 1; }
    else
      curl -fsSL -o "$file.part" "$url" || { rm -f "$file.part"; return 1; }
    fi
    mv "$file.part" "$file"
  fi
  rm -rf "$dest"
  mkdir -p "$dest"
  case "$file" in
    *.zip) if [[ $OS == windows ]]; then
             # Windows' own bsdtar reads zips; Git Bash's GNU tar does not. Expand-Archive
             # can fail to load its module when PSModulePath comes from PowerShell 7.
             local wtar="$(cygpath -u "${SYSTEMROOT:-C:\\Windows}")/System32/tar.exe"
             if [[ -x $wtar ]]; then "$wtar" -xf "$(native "$file")" -C "$(native "$dest")"
             else powershell -NoProfile -Command "Expand-Archive -Force '$(native "$file")' '$(native "$dest")'"; fi
           else unzip -q "$file" -d "$dest"; fi ;;
    *.tar.gz|*.tgz) tar -xzf "$file" -C "$dest" ;;
    *) tar -xf "$file" -C "$dest" ;;
  esac
  [[ -f "$dest/$binary" ]] || die "$url has no $binary"
  chmod +x "$dest/$binary"
  echo "$url"
  stamp "$name" "$url"
}

# git_at URL REF DIR: a checkout of REF in DIR (cloned, or fetched when DIR is there).
git_at() {
  local url="$1" ref="$2" dir="$3"
  if [[ -d "$dir/.git" ]]; then
    git -C "$dir" fetch --quiet --tags origin
  elif [[ -e "$dir" ]]; then
    die "$dir is there but is not a git checkout: move it away or pick another --dir"
  else
    git clone --quiet "$url" "$dir"
  fi
  git -C "$dir" -c advice.detachedHead=false checkout --quiet "$ref"
  git -C "$dir" rev-parse HEAD
}

ARCHIVE=.tar.gz
[[ $OS == windows ]] && ARCHIVE=.zip
GITHUB=https://github.com

# Each engine: download its release binary, or build it (--build-all, or no binary for this
# system). Sets BIN_<ENGINE>.

# --- Fairy-Stockfish, Akhara's fork --------------------------------------------------------

get_fsf() {
  if ((BUILD_ALL == 0)); then
    local name=fairy-stockfish-akhara-$PLATFORM
    step "Fairy-Stockfish (Akhara's fork), release $FSF_RELEASE"
    if download fsf-bin "$GITHUB/Villi14/Fairy-Stockfish/releases/download/$FSF_RELEASE/$name$ARCHIVE" \
         "$name/fairy-stockfish$EXE"; then
      BIN_FSF="$ENGINES/fsf-bin/$name/fairy-stockfish$EXE"; return
    fi
    echo "no binary for $PLATFORM: building it"
  fi
  local dir="$ENGINES/fairy-stockfish" ref="$FSF_REF" head
  [[ -n "$ref" ]] || ref="$(git -C "$REPO" ls-tree HEAD referee/third_party/fairy-stockfish | awk '{print $3}')"
  step "Fairy-Stockfish (Akhara's fork) from source at $ref"
  head="$(git_at "$FSF_URL" "$ref" "$dir")"
  BIN_FSF="$dir/src/stockfish$EXE"
  local s="$head $ARCH largeboards all"
  fresh fsf "$s" "$BIN_FSF" && { echo "up to date"; return; }
  run_logged fsf make -C "$dir/src" -j"$JOBS" build ARCH="$ARCH" largeboards=yes all=yes ${MAKE_COMP[@]+"${MAKE_COMP[@]}"}
  stamp fsf "$s"
}

# --- Stockfish -----------------------------------------------------------------------------

get_stockfish() {
  if ((BUILD_ALL == 0)); then
    local sf=""
    case $PLATFORM in
      linux-x64-avx2) sf=ubuntu-x86-64-avx2 ;;
      linux-x64) sf=ubuntu-x86-64-sse41-popcnt ;;
      macos-arm64) sf=macos-m1-apple-silicon ;;
      macos-x64) has_avx2 && sf=macos-x86-64-avx2 || sf=macos-x86-64-sse41-popcnt ;;
      windows-x64-avx2) sf=windows-x86-64-avx2 ;;
      windows-x64) sf=windows-x86-64-sse41-popcnt ;;
    esac
    step "Stockfish, release $STOCKFISH_RELEASE"
    local ext=.tar; [[ $OS == windows ]] && ext=.zip
    if [[ -n "$sf" ]] && download stockfish-bin \
         "$GITHUB/official-stockfish/Stockfish/releases/download/$STOCKFISH_RELEASE/stockfish-$sf$ext" \
         "stockfish/stockfish-$sf$EXE"; then
      BIN_STOCKFISH="$ENGINES/stockfish-bin/stockfish/stockfish-$sf$EXE"; return
    fi
    echo "no binary for $PLATFORM: building it"
  fi
  local dir="$ENGINES/stockfish" head
  step "Stockfish from source, $STOCKFISH_REF"
  head="$(git_at "$STOCKFISH_URL" "$STOCKFISH_REF" "$dir")"
  BIN_STOCKFISH="$dir/src/stockfish$EXE"
  local s="$head $ARCH"
  fresh stockfish "$s" "$BIN_STOCKFISH" && { echo "up to date"; return; }
  # downloads its network
  run_logged stockfish make -C "$dir/src" -j"$JOBS" build ARCH="$ARCH" ${MAKE_COMP[@]+"${MAKE_COMP[@]}"}
  stamp stockfish "$s"
}

# --- Pikafish, Fairy-Max, Sjaak II: Akhara's lab-engines release --------------------------

LAB_ENGINES_URL="$GITHUB/Villi14/akhara/releases/download/$LAB_ENGINES_RELEASE"

get_pikafish() {
  if ((BUILD_ALL == 0)); then
    local name=pikafish-$PIKAFISH_REF-$PLATFORM
    step "Pikafish $PIKAFISH_REF, release $LAB_ENGINES_RELEASE"
    if download pikafish-bin "$LAB_ENGINES_URL/$name$ARCHIVE" "$name/pikafish$EXE"; then
      BIN_PIKAFISH="$ENGINES/pikafish-bin/$name/pikafish$EXE"; return
    fi
    echo "no binary for $PLATFORM: building it"
  fi
  local dir="$ENGINES/pikafish" head
  step "Pikafish from source, $PIKAFISH_REF"
  head="$(git_at "$PIKAFISH_URL" "$PIKAFISH_REF" "$dir")"
  BIN_PIKAFISH="$dir/src/pikafish$EXE"
  local s="$head $ARCH $PIKAFISH_NET_SHA256" net="$dir/src/pikafish.nnue" archive
  fresh pikafish "$s" "$BIN_PIKAFISH" && [[ "$(sha256 "$net")" == "$PIKAFISH_NET_SHA256" ]] && { echo "up to date"; return; }
  # The network of this tag, from its release archive (cmake -E tar reads 7z); with it in
  # place, make does not fetch master-net, which fits only Pikafish's master.
  archive="$DOWNLOADS/$(basename "$PIKAFISH_NET_ARCHIVE")"
  [[ -f "$archive" ]] || curl -fsSL -o "$archive" "$PIKAFISH_NET_ARCHIVE"
  rm -f "$net"
  (cd "$dir/src" && cmake -E tar xf "$archive" pikafish.nnue)
  [[ "$(sha256 "$net")" == "$PIKAFISH_NET_SHA256" ]] || die "$net: not the network $PIKAFISH_NET_SHA256"
  run_logged pikafish make -C "$dir/src" -j"$JOBS" build ARCH="$ARCH" ${MAKE_COMP[@]+"${MAKE_COMP[@]}"}
  stamp pikafish "$s"
}

get_fairymax() {
  if ((BUILD_ALL == 0)); then
    local name=fairymax-${FAIRYMAX_REF:0:7}-$PLATFORM_BASE
    step "Fairy-Max ${FAIRYMAX_REF:0:7}, release $LAB_ENGINES_RELEASE"
    if download fairymax-bin "$LAB_ENGINES_URL/$name$ARCHIVE" "$name/fairymax$EXE"; then
      BIN_FAIRYMAX="$ENGINES/fairymax-bin/$name/fairymax$EXE"; return
    fi
    echo "no binary for $PLATFORM_BASE: building it"
  fi
  local dir="$ENGINES/fairymax" head
  step "Fairy-Max from source, $FAIRYMAX_REF"
  head="$(git_at "$FAIRYMAX_URL" "$FAIRYMAX_REF" "$dir")"
  BIN_FAIRYMAX="$dir/fairymax$EXE"
  fresh fairymax "$head" "$BIN_FAIRYMAX" && { echo "up to date"; return; }
  rm -f "$dir/fairymax" "$dir/fairymax.exe"
  # Old C: gnu89 for its implicit declarations; -w for the many warnings of new compilers.
  # Only the engine: the Makefile's default also builds ShaMax and MaxQi.
  local cc=cc; [[ $OS == windows ]] && cc=gcc
  run_logged fairymax make -C "$dir" fairymax CC="${FAIRYMAX_CC:-$cc}" CFLAGS="-O2 -std=gnu89 -w"
  stamp fairymax "$head"
}

get_sjaak() {
  if ((BUILD_ALL == 0)); then
    local name=sjaakii-1.4.1-$PLATFORM_BASE
    step "Sjaak II 1.4.1, release $LAB_ENGINES_RELEASE"
    if download sjaak-bin "$LAB_ENGINES_URL/$name$ARCHIVE" "$name/sjaakii$EXE"; then
      BIN_SJAAK="$ENGINES/sjaak-bin/$name/sjaakii$EXE"; return
    fi
    echo "no binary for $PLATFORM_BASE: building it"
  fi
  local dir="$ENGINES/sjaakii" tarball sum
  tarball="$dir/$(basename "$SJAAK_URL")"
  step "Sjaak II from source, $(basename "$SJAAK_URL")"
  mkdir -p "$dir"
  [[ -f "$tarball" ]] || curl -fsSL -o "$tarball" "$SJAAK_URL"
  sum="$(sha256 "$tarball")"
  [[ "$sum" == "$SJAAK_SHA256" ]] || die "$tarball: sha256 $sum, expected $SJAAK_SHA256"
  BIN_SJAAK="$dir/SjaakII/build/sjaakii$EXE"
  sum="$sum-$(sha256 "$REPO/tools/sjaakii-1.4.1.patch")"   # a changed patch rebuilds it
  fresh sjaak "$sum" "$BIN_SJAAK" && { echo "up to date"; return; }
  rm -rf "$dir/SjaakII"
  tar -xzf "$tarball" -C "$dir"
  [[ -d "$dir/SjaakII" ]] || die "the Sjaak II tarball has no SjaakII/"
  # its playmove() reads in front of an array, and dies in a later game (the patch says why)
  patch -s -p1 -d "$dir/SjaakII" < "$REPO/tools/sjaakii-1.4.1.patch"
  # Its CMakeLists asks for a CMake older than 3.5, which CMake 4 refuses by default.
  # On Windows it builds with MinGW's gcc, as in lab-engines.yml: its flags are gcc's, its
  # find_library(m) finds no libm there (M_LIB is the path of libm.a), and the install prefix
  # goes into an unquoted -DDATADIR, so it must have no spaces (not "Program Files (x86)").
  local gen=()
  [[ $OS == windows ]] && gen=(-G Ninja -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++
    -DM_LIB="$(cygpath -m "$(gcc -print-file-name=libm.a)")" -DCMAKE_INSTALL_PREFIX=C:/sjaakii)
  # its SSE 4.2 is on by default, with no check of the CPU: gcc on ARM refuses -msse4.2
  [[ "$(uname -m)" == x86_64 ]] || gen+=(-DWANT_SSE42=OFF)
  # Windows gives an exe 2 MB of stack by default, and Sjaak II overflows it (0xC00000FD) at
  # "variant capablanca" and on every board wider than 8 files: ask for 64 MB
  [[ $OS == windows ]] && gen+=(-DCMAKE_EXE_LINKER_FLAGS=-Wl,--stack,67108864)
  run_logged sjaak-configure cmake ${gen[@]+"${gen[@]}"} \
    -S "$dir/SjaakII" -B "$dir/SjaakII/build" -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5
  run_logged sjaak cmake --build "$dir/SjaakII/build" --target sjaakii -j"$JOBS"
  stamp sjaak "$sum"
}

# --- MicroChess: xboard protocol version 1, one C file -------------------------------------

get_microchess() {
  local dir="$ENGINES/microchess" head
  step "MicroChess from source, ${MICROCHESS_REF:0:7}"
  head="$(git_at "$MICROCHESS_URL" "$MICROCHESS_REF" "$dir")"
  BIN_MICROCHESS="$dir/MicroChess$EXE"
  fresh microchess "$head" "$BIN_MICROCHESS" && { echo "up to date"; return; }
  # cl's options with a dash: Git Bash would take /O2 for a path
  if [[ $OS == windows ]]; then (cd "$dir" && run_logged microchess cl -nologo -O2 -w -Fe:MicroChess.exe MicroChess.c)
  else run_logged microchess cc -O3 -w -o "$BIN_MICROCHESS" "$dir/MicroChess.c"; fi
  # it has no features or name to ask for: a first move shows that it runs
  printf 'new\ngo\nquit\n' | "$BIN_MICROCHESS" | grep -q '^move ' || die "$BIN_MICROCHESS does not move"
  stamp microchess "$head"
}

# --- Maharajah -----------------------------------------------------------------------------

get_maharajah() {
  if ((BUILD_ALL == 0)); then
    local name=maharajah-${MAHARAJAH_RELEASE#v}-$PLATFORM
    step "Maharajah, release $MAHARAJAH_RELEASE"
    if download maharajah-bin "$GITHUB/Villi14/MaharajahCXX/releases/download/$MAHARAJAH_RELEASE/$name$ARCHIVE" \
         "$name/Maharajah$EXE"; then
      BIN_MAHARAJAH="$ENGINES/maharajah-bin/$name/Maharajah$EXE"; return
    fi
    echo "no binary for $PLATFORM: building it"
  fi
  local dir="$DIR/MaharajahCXX" head
  step "Maharajah from source (MaharajahCXX), $MAHARAJAH_REF"
  head="$(git_at "$MAHARAJAH_URL" "$MAHARAJAH_REF" "$dir")"
  BIN_MAHARAJAH="$dir/build/sources/Maharajah$EXE"
  fresh maharajah "$head" "$BIN_MAHARAJAH" && { echo "up to date"; return; }
  run_logged maharajah-configure ${CMAKE_ENV[@]+"${CMAKE_ENV[@]}"} cmake ${CMAKE_GEN[@]+"${CMAKE_GEN[@]}"} \
    -S "$dir" -B "$dir/build" -DCMAKE_BUILD_TYPE=Release -DMAHARAJAH_BUILD_TESTS=OFF
  run_logged maharajah cmake --build "$dir/build" -j"$JOBS"
  [[ -x "$BIN_MAHARAJAH" ]] || die "no $BIN_MAHARAJAH after the build"
  stamp maharajah "$head"
}

# --- akhara --------------------------------------------------------------------------------

build_akhara() {
  step "akhara: referee, CLI, Akhara Sparring, test engine"
  git -C "$REPO" submodule update --init --recursive
  # an existing build directory keeps its generator (CMake refuses to change it)
  drop_stale_cmake_caches
  local gen=()
  [[ -f "$REPO/referee/build/CMakeCache.txt" ]] || gen=(${CMAKE_GEN[@]+"${CMAKE_GEN[@]}"})
  run_logged akhara-configure ${CMAKE_ENV[@]+"${CMAKE_ENV[@]}"} cmake ${gen[@]+"${gen[@]}"} \
    -S "$REPO/referee" -B "$REPO/referee/build" -DCMAKE_BUILD_TYPE=Release
  run_logged akhara cmake --build "$REPO/referee/build" -j"$JOBS"
  step "akhara: referee tests (ctest)"
  run_logged akhara-ctest ctest --test-dir "$REPO/referee/build" -j"$JOBS" --output-on-failure
  tail -n 3 "$LOGS/akhara-ctest.log"
  step "Dart packages: lab and ui"
  (cd "$REPO/lab" && run_logged lab-pub dart pub get)
  (cd "$REPO/ui" && run_logged ui-pub flutter pub get)
}

# A CMake cache remembers the compiler's full path. After a Visual Studio (or Xcode, or gcc)
# update that path may be gone, and every configure fails with "is not a full path to an
# existing compiler tool". Build directories are disposable, so drop such a one.
drop_stale_cmake_caches() {
  local cache dir line path
  for cache in "$REPO"/referee/build/CMakeCache.txt "$REPO"/ui/build/*/CMakeCache.txt \
               "$REPO"/ui/build/*/*/CMakeCache.txt; do
    [[ -f $cache ]] || continue
    dir="$(dirname "$cache")"
    while IFS= read -r line; do
      path="${line#*=}"
      [[ -z $path || $path == *-NOTFOUND ]] && continue
      [[ $OS == windows && $path =~ ^[A-Za-z]: ]] && path="$(cygpath -u "$path")"
      if [[ ! -e $path ]]; then
        echo "full_test: $cache points at $path, which is gone; removing $dir"
        rm -rf "$dir"
        break
      fi
    done < <(grep -E '^(CMAKE_(C|CXX)_COMPILER|CMAKE_MAKE_PROGRAM|CMAKE_LINKER|CMAKE_RC_COMPILER):FILEPATH=' "$cache")
  done
}

# --- the tests -----------------------------------------------------------------------------

SUMMARY=()   # "name|result" (no associative arrays: macOS has bash 3.2)
run_test() {
  local name="$1"; shift
  local file="integration_test/${name}_test.dart"
  step "integration test $file"
  local start=$SECONDS status=0
  (cd "$REPO/ui" && flutter test "$file" -d "$DEVICE" "$@") 2>&1 | tee "$LOGS/test-$name.log" || status=$?
  local took=$(( (SECONDS - start) / 60 ))
  if ((status == 0)); then SUMMARY+=("$name|passed (${took} min)"); else SUMMARY+=("$name|FAILED (${took} min)"); fi
}

# the lab's scenarios the app cannot play (lab_suites skips them), in the CLI
run_lab_cli() {
  step "lab scenarios in the CLI"
  local start=$SECONDS status=0
  {
    bash "$REPO/lab/lab" run faults --only=start_failure,cancelled --no-record &&
      bash "$REPO/lab/lab" run maharajah --only=self_play --no-record
  } 2>&1 | tee "$LOGS/test-lab_cli.log" || status=$?
  local took=$(( (SECONDS - start) / 60 ))
  if ((status == 0)); then SUMMARY+=("lab_cli|passed (${took} min)"); else SUMMARY+=("lab_cli|FAILED (${took} min)"); fi
}

check_tools
ARCH="$(engine_arch)"
mode="release binaries for $PLATFORM"
((BUILD_ALL)) && mode="built from source, ARCH=$ARCH"
((DRAFTS && !BUILD_ALL)) && mode="$mode, draft releases too (gh)"
step "Akhara full test: $REPO; engines in $ENGINES ($mode); $JOBS jobs; logs in $LOGS"

get_fsf
get_stockfish
get_pikafish
get_fairymax
get_sjaak
get_microchess
get_maharajah
((SKIP_BUILD == 1)) || build_akhara

# Where the lab and the tests find everything (lab/lib/workspace.dart): every path given,
# as the native tools read it.
binaries=(
  AKHARA_BIN "$REPO/referee/build/akhara$EXE"
  AKHARA_FAKE_ENGINE "$REPO/referee/build/akhara_fake_engine$EXE"
  AKHARA_LAB_SPARRING "$REPO/referee/build/akhara_sparring$EXE"
  AKHARA_LAB_MAHARAJAH "$BIN_MAHARAJAH"
  AKHARA_LAB_FSF "$BIN_FSF"
  AKHARA_LAB_STOCKFISH "$BIN_STOCKFISH"
  AKHARA_LAB_PIKAFISH "$BIN_PIKAFISH"
  AKHARA_LAB_FAIRYMAX "$BIN_FAIRYMAX"
  AKHARA_LAB_SJAAK "$BIN_SJAAK"
  AKHARA_LAB_MICROCHESS "$BIN_MICROCHESS"
)
for ((i = 0; i < ${#binaries[@]}; i += 2)); do
  bin="${binaries[i + 1]}"
  [[ -x "$bin" ]] || die "missing $bin"
  export "${binaries[i]}=$(native "$bin")"
done
[[ -f "$(dirname "$BIN_PIKAFISH")/pikafish.nnue" ]] || die "no pikafish.nnue beside $BIN_PIKAFISH"
[[ -f "$(dirname "$BIN_FAIRYMAX")/data/fmax.ini" ]] || die "no data/fmax.ini beside $BIN_FAIRYMAX"
AKHARA_LAB_ENGINES="$(native "$ENGINES")"
AKHARA_LAB_FAIRYMAX_INI="$(native "$(dirname "$BIN_FAIRYMAX")/data/fmax.ini")"
AKHARA_LAB_DIR="$(native "$REPO/lab")"
export AKHARA_LAB_ENGINES AKHARA_LAB_FAIRYMAX_INI AKHARA_LAB_DIR

# what is tested with what, for the log and docs/FULL_TEST.md
step "Engines"
{
  printf '  %-18s %s\n' "Fairy-Stockfish" "$(printf 'uci\nquit\n' | "$BIN_FSF" | grep -m1 '^id name' | cut -c9-)"
  printf '  %-18s %s\n' "Stockfish" "$(printf 'uci\nquit\n' | "$BIN_STOCKFISH" | grep -m1 '^id name' | cut -c9-)"
  printf '  %-18s %s\n' "Pikafish" "$(printf 'uci\nquit\n' | "$BIN_PIKAFISH" | grep -m1 '^id name' | cut -c9-)"
  printf '  %-18s %s\n' "Maharajah" "$(printf 'uci\nquit\n' | "$BIN_MAHARAJAH" | grep -m1 '^id name' | cut -c9-)"
  printf '  %-18s %s\n' "Fairy-Max" "$BIN_FAIRYMAX"
  printf '  %-18s %s\n' "Sjaak II" "$BIN_SJAAK"
  printf '  %-18s %s\n' "MicroChess" "$BIN_MICROCHESS"
} 2>/dev/null || true
# Pikafish loads its network at isready, so "uci" alone does not show a wrong one: it says
# so and exits, and every xiangqi game of the lab ends in an engine failure.
printf 'uci\nisready\nposition startpos\ngo depth 1\n' | "$BIN_PIKAFISH" 2>&1 | grep -q '^bestmove' \
  || die "Pikafish does not search: no pikafish.nnue for its version beside $BIN_PIKAFISH?"

IFS=',' read -r -a tests <<< "$TESTS"
for t in "${tests[@]}"; do
  case "$t" in
    live_game|new_features|start_variants) run_test "$t" ;;
    fsf_variants) run_test "$t" --dart-define=FSF_VARIANTS="$AKHARA_LAB_FSF" ;;
    lab_suites) run_test "$t" --dart-define=LAB_SUITE="$SUITE" --dart-define=LAB_ONLY="$ONLY" ;;
    lab_cli) run_lab_cli ;;
    *) die "unknown test $t (live_game, new_features, start_variants, fsf_variants, lab_suites, lab_cli)" ;;
  esac
done

step "Summary"
failed=0
for line in "${SUMMARY[@]}"; do
  printf '  %-16s %s\n' "${line%%|*}" "${line#*|}"
  [[ "${line#*|}" == passed* ]] || failed=1
done
echo "  logs: $LOGS; lab reports: $REPO/lab/build/reports/app/"
grep -h '^FAIL ' "$LOGS"/test-*.log 2>/dev/null | sed 's/^/  /' || true
exit "$failed"
