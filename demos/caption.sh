#!/usr/bin/env bash
# Prints a key caption centred in a tmux popup, then closes it.
# Used by keys.conf: caption.sh "Alt+Z" "zoom" [seconds]
key=$1 label=$2 secs=${3:-1.5}
printf '\033[?25l'   # hide the cursor
text="$key  $label"
pad=$(( (42 - ${#text}) / 2 ))   # 42 = popup width 44 minus its border
printf '%*s\033[1m%s\033[22m  %s' "$pad" "" "$key" "$label"
sleep "$secs"
