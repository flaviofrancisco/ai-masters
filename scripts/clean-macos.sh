#!/usr/bin/env bash
# Recursively remove macOS metadata and junk from this project.
# Usage: scripts/clean-macos.sh [--dry-run]
set -euo pipefail

usage() {
  echo "Usage: $(basename "$0") [--dry-run]"
  echo "Delete .DS_Store, AppleDouble ._* sidecars, __MACOSX, and related macOS junk."
}

dry_run=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry_run=1 ;;
    -h|--help) usage; exit 0 ;;
    *)
      echo "Unknown option: $arg" >&2
      usage >&2
      exit 1
      ;;
  esac
done

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# -depth visits children before parents, so a junk directory is removed
# only after anything inside it that also matches has already been listed.
# .git is skipped so repository objects, refs, and hooks stay untouched.
count=0
failed=0
while IFS= read -r -d '' path; do
  if [[ "$dry_run" -eq 1 ]]; then
    printf 'would remove %s\n' "$path"
  elif rm -rf -- "$path" 2>/dev/null; then
    printf 'removed %s\n' "$path"
  else
    printf 'failed %s\n' "$path" >&2
    failed=$((failed + 1))
    continue
  fi
  count=$((count + 1))
done < <(find "$root" -depth \
  ! -path "$root/.git" \
  ! -path "$root/.git/*" \
  \( \
    -name '.DS_Store' -o \
    -name '.AppleDouble' -o \
    -name '.LSOverride' -o \
    -name '._*' -o \
    -name '__MACOSX' -o \
    -name '.Spotlight-V100' -o \
    -name '.Trashes' -o \
    -name '.fseventsd' -o \
    -name '.TemporaryItems' -o \
    -name '.DocumentRevisions-V100' -o \
    -name '.VolumeIcon.icns' -o \
    -name '.com.apple.timemachine.donotpresent' -o \
    -name '.AppleDB' -o \
    -name '.AppleDesktop' -o \
    -name '.apdisk' -o \
    -name 'Network Trash Folder' -o \
    -name 'Temporary Items' -o \
    -name $'Icon\r' \
  \) -print0)

if [[ "$dry_run" -eq 1 ]]; then
  printf 'Dry run: %s item(s) would be removed under %s\n' "$count" "$root"
else
  printf 'Removed %s macOS item(s) under %s\n' "$count" "$root"
  if [[ "$failed" -gt 0 ]]; then
    printf 'Failed to remove %s item(s)\n' "$failed" >&2
    exit 1
  fi
fi
