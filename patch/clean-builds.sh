#!/usr/bin/env bash
# Reclaim build artifacts without touching the installed app or source checkouts.
#
# Usage: patch/clean-builds.sh [incremental|debug|all]
#   incremental  (default) incremental caches and Moonframe scratch builds
#   debug        all dev/test artifacts, keeps target/release for fast relinks
#   all          every target directory, release included
#
# Never run `cargo clean` from vendor/: its target directory also holds the
# pk-app and pr-* source checkouts.

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mode="${1:-incremental}"

case "$mode" in
  incremental | debug | all) ;;
  *)
    echo "usage: $0 [incremental|debug|all]" >&2
    exit 2
    ;;
esac

targets="$(
  {
    for candidate in \
      "$root/vendor/target/target" \
      "$root/vendor/target/pk-app/target" \
      "$root"/vendor/target/*/target; do
      [ -d "$candidate" ] && printf '%s\n' "$candidate"
    done
  } | sort -u
)"

total_kb=0

size_kb() {
  du -sk "$1" 2>/dev/null | awk '{print $1}'
}

human() {
  awk -v k="$1" 'BEGIN {
    if (k >= 1048576) printf "%.1f GB", k / 1048576;
    else if (k >= 1024) printf "%.0f MB", k / 1024;
    else printf "0 MB";
  }'
}

reclaim() {
  local path="$1" kb
  [ -e "$path" ] || return 0
  kb="$(size_kb "$path")"
  kb="${kb:-0}"
  rm -rf "$path"
  total_kb=$((total_kb + kb))
  printf '  removed %-52s %s\n' "${path#"$root"/}" "$(human "$kb")"
}

[ -n "$targets" ] || {
  echo "No target directories found under $root/vendor/target."
  exit 0
}

while IFS= read -r target; do
  [ -n "$target" ] || continue
  case "$mode" in
    incremental)
      reclaim "$target/debug/incremental"
      reclaim "$target/moonframe"
      reclaim "$target/tmp"
      ;;
    debug)
      reclaim "$target/debug"
      reclaim "$target/moonframe"
      reclaim "$target/tmp"
      ;;
    all)
      reclaim "$target"
      ;;
  esac
done <<<"$targets"

echo "Reclaimed $(human "$total_kb"). Mode: $mode."
