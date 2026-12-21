#!/usr/bin/env bash

file_name="$1"
file_extension="$2"
short_note="$3"

echo "Looking at \"$file_name\""
cat "$file_name"
# shellcheck disable=SC2016
echo 'Careful: rm * deletes everything and $HOME is your home directory'
echo "Pattern: *.$file_extension"
printf '%s\n' *."$file_extension"
echo "Note: $short_note"
