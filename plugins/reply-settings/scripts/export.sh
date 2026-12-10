#!/bin/sh
# Print the reply rules for a different assistant, and count the characters.
# Usage: export.sh [short] [--ids ID ...]
#   short:        leave out the lines that start with "Example:".
#   --ids ID ...: use these setting ids. Default: the list of the person, or the defaults.
. "$(dirname "$0")/lib.sh"
mode=full
if [ "$1" = short ]; then
  mode=short
  shift
fi
if [ "$1" = --ids ]; then
  shift
  text=$(printf '%s\n' "$@" | filter_ids | print_instructions export "$mode")
else
  text=$(selected_ids "$(list_file)" | print_instructions export "$mode")
fi
printf '%s\n' "$text"
printf '%s\n' '-----'
printf 'Characters: %s\n' "$(printf '%s' "$text" | wc -m | tr -d ' ')"
exit 0
