#!/bin/sh
printf '\033c\033]0;%s\a' MFG Game Jam
base_path="$(dirname "$(realpath "$0")")"
"$base_path/MFG Game Jam.x86_64" "$@"
