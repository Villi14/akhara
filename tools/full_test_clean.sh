#!/usr/bin/env bash
# Removes what tools/full_test.sh left behind: the engines it downloaded or built, and
# optionally its logs and akhara's own builds. Shows what goes and asks first.
#
#   bash tools/full_test_clean.sh [--logs] [--akhara] [--all] [--dir=DIR] [--dry-run] [--yes]
#
#   (default)  <dir>/engines (binaries and source builds), <dir>/downloads, <dir>/MaharajahCXX
#   --logs     also <dir>/logs
#   --akhara   also akhara's builds: referee/build, ui/build (and Flutter's cache of it),
#              lab/build (the lab's reports)
#   --all      all of it: the whole <dir>, and --akhara
#   --dir=DIR  full_test.sh's work directory (../akhara-deps)
#   --dry-run  only show what would go
#   --yes      do not ask
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="$(dirname "$REPO")/akhara-deps"
LOGS=0 AKHARA=0 ALL=0 DRY=0 YES=0

usage() { sed -n '2,14p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }
for arg in "$@"; do
  case "$arg" in
    --logs) LOGS=1 ;;
    --akhara) AKHARA=1 ;;
    --all) ALL=1 LOGS=1 AKHARA=1 ;;
    --dir=*) DIR="${arg#--dir=}" ;;
    --dry-run) DRY=1 ;;
    --yes|-y) YES=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "full_test_clean: unknown option $arg" >&2; usage >&2; exit 64 ;;
  esac
done

targets=()
if [[ -d "$DIR" ]]; then
  DIR="$(cd "$DIR" && pwd)"
  # never the repository, its parent or a system directory: only full_test.sh's own
  case "$DIR" in
    /|"$HOME"|"$REPO"|"$REPO"/*|"$(dirname "$REPO")")
      echo "full_test_clean: refusing to clean $DIR" >&2; exit 1 ;;
  esac
  if [[ ! -d "$DIR/engines" && ! -d "$DIR/downloads" && ! -d "$DIR/logs" ]]; then
    echo "full_test_clean: $DIR has no engines/, downloads/ or logs/: not full_test.sh's directory" >&2
    exit 1
  fi
  if ((ALL)); then
    targets+=("$DIR")
  else
    targets+=("$DIR/engines" "$DIR/downloads" "$DIR/MaharajahCXX")
    ((LOGS)) && targets+=("$DIR/logs")
  fi
fi
# flutter_build goes with ui/build: its stamps would tell Flutter that build/native_assets is
# still there, and the next Linux build fails in CMake's install
((AKHARA)) && targets+=("$REPO/referee/build" "$REPO/ui/build"
  "$REPO/ui/.dart_tool/flutter_build" "$REPO/lab/build")

existing=()
for t in ${targets[@]+"${targets[@]}"}; do [[ -e "$t" ]] && existing+=("$t"); done
if ((${#existing[@]} == 0)); then
  echo "Nothing to clean."
  exit 0
fi

echo "To remove:"
for t in "${existing[@]}"; do
  printf '  %8s  %s\n' "$(du -sh "$t" 2>/dev/null | cut -f1)" "$t"
done
((DRY)) && exit 0

if ((YES == 0)); then
  read -r -p "Remove these? [y/N] " answer
  [[ "$answer" == [yY]* ]] || { echo "Nothing removed."; exit 0; }
fi
for t in "${existing[@]}"; do
  rm -rf "$t"
  echo "removed $t"
done
echo "The next tools/full_test.sh downloads and builds again."
