#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir "$work/sub"
touch "$work/recent.log"
touch -d '8 days ago' "$work/old file.log" "$work/sub/keep.log" "$work/keep.txt"
ln -s "$work/keep.txt" "$work/link.log"
bash log_cleanup.sh "$work"
[[ -f "$work/old file.log" ]]
if bash log_cleanup.sh "$work" --typo; then exit 1; fi
bash log_cleanup.sh "$work" --delete
[[ ! -e "$work/old file.log" && -f "$work/recent.log" && -f "$work/sub/keep.log" ]]
[[ -L "$work/link.log" && -f "$work/keep.txt" ]]
echo "Cleanup checks passed"
