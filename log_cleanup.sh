#!/usr/bin/env bash
# Preview old application logs. Deletion requires an explicit second argument.
set -euo pipefail

if (( $# < 1 || $# > 2 )) || [[ ${2:---dry-run} != --dry-run && ${2:-} != --delete ]]; then
    echo "Usage: bash log_cleanup.sh DIRECTORY [--dry-run|--delete]" >&2
    exit 2
fi
[[ -n $1 && ! -L $1 && -d $1 ]] || { echo "Expected a real directory" >&2; exit 2; }
directory=$(realpath -e -- "$1")
case "$directory" in
    /|/var|/var/log|/home|/etc|/usr|/tmp|/root|"$HOME")
        echo "Choose a dedicated application log directory" >&2
        exit 2 ;;
esac

action=(-printf 'Would delete %p\n')
if [[ ${2:-} == --delete ]]; then
    action=(-delete -printf 'Deleted %p\n')
fi
find "$directory" -maxdepth 1 -type f -name '*.log' ! -newermt '7 days ago' "${action[@]}"
