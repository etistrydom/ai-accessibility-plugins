#!/bin/sh
# Write the reply rules of the person to two files that the person can read:
#   instructions.md and reminder.txt, in the folder ai-accessibility of the
#   Claude Code settings folder (default: ~/.claude/ai-accessibility).
# The hooks do not read these two files. The hooks join the catalog files directly.
. "$(dirname "$0")/lib.sh"
mkdir -p "$USER_DIR" || exit 1
list=$(list_file)
selected_ids "$list" | print_instructions > "$USER_DIR/instructions.md"
selected_ids "$list" | print_reminder > "$USER_DIR/reminder.txt"
printf 'Settings list: %s\n' "$list"
printf 'Wrote: %s\n' "$USER_DIR/instructions.md"
printf 'Wrote: %s\n' "$USER_DIR/reminder.txt"

# Report each line of the list that the scripts do not use.
tr -d '\r' < "$list" | while IFS= read -r raw || [ -n "$raw" ]; do
  case "$raw" in
    ''|\#*) continue ;;
  esac
  id=$(printf '%s\n' "$raw" | filter_ids)
  if [ -z "$id" ]; then
    printf 'Warning: the line "%s" is not a setting id. The line has no effect.\n' "$raw"
  elif [ "$id" != reminder ] && [ ! -f "$CATALOG/$id.md" ]; then
    printf 'Warning: no catalog file for the id "%s". The id has no effect.\n' "$id"
  fi
done
exit 0
