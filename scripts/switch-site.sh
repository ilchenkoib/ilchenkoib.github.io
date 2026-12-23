#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
case "${1:-}" in
  draft) source_file="$root/drafts/homepage-v1.html" ;;
  blocker) source_file="$root/drafts/blocker.html" ;;
  *) printf 'Usage: %s {draft|blocker}\n' "$0" >&2; exit 2 ;;
esac
if [ "$#" -ne 1 ]; then
  printf 'Usage: %s {draft|blocker}\n' "$0" >&2
  exit 2
fi
if [ ! -f "$source_file" ]; then
  printf 'Missing template: %s\n' "$source_file" >&2
  exit 1
fi
if ! git -C "$root" diff --quiet HEAD -- index.html; then
  printf 'index.html has uncommitted changes; commit or save them before switching.\n' >&2
  exit 1
fi
if cmp -s "$source_file" "$root/index.html"; then
  printf '%s is already selected. Nothing changed.\n' "$1"
  exit 0
fi
cp -- "$source_file" "$root/index.html"
printf 'Selected %s locally. To publish:\n  cd "%s"\n  git add index.html\n  git commit -m "Switch site to %s"\n  git push\n' "$1" "$root" "$1"
