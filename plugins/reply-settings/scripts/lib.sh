# Shared functions for the scripts of the reply-settings plugin.
# POSIX sh only, so that a computer needs no extra tool.

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
PLUGIN_ROOT=${CLAUDE_PLUGIN_ROOT:-$(dirname "$SCRIPT_DIR")}
CATALOG="$PLUGIN_ROOT/catalog"
USER_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/ai-accessibility"

# Read lines from stdin. Print each valid setting id on its own line.
# Remove spaces, tabs and carriage returns. Skip comments and empty lines.
# Skip an id with a character that is not a-z, 0-9 or "-", because an id
# becomes a file name. Skip the two catalog files that are not settings.
filter_ids() {
  tr -d '\r \t' | while IFS= read -r id || [ -n "$id" ]; do
    case "$id" in
      ''|\#*) continue ;;
      *[!a-z0-9-]*) continue ;;
      header|settings) continue ;;
    esac
    printf '%s\n' "$id"
  done
}

# Print the valid setting ids of one list file.
selected_ids() {
  filter_ids < "$1" 2>/dev/null
}

# The list of selected setting ids: the list of the person, or the defaults.
# The defaults also apply if the list of the person holds no valid id.
list_file() {
  if [ -f "$USER_DIR/selected.txt" ] && [ -n "$(selected_ids "$USER_DIR/selected.txt")" ]; then
    printf '%s\n' "$USER_DIR/selected.txt"
  else
    printf '%s\n' "$CATALOG/defaults.txt"
  fi
}

# Read setting ids from stdin, and print the instruction text.
# Usage: print_instructions [export] [short]
#   export: leave out the settings that work in Claude Code only.
#   short:  leave out the lines that start with "Example:".
print_instructions() {
  mode_export=no
  mode_short=no
  for arg in "$@"; do
    case "$arg" in
      export) mode_export=yes ;;
      short) mode_short=yes ;;
    esac
  done
  cat "$CATALOG/header.md"
  while IFS= read -r id; do
    file="$CATALOG/$id.md"
    [ -f "$file" ] || continue
    if [ "$mode_export" = yes ] && selected_ids "$CATALOG/claude-code-only.txt" | grep -qx "$id"; then
      continue
    fi
    printf '\n'
    if [ "$mode_short" = yes ]; then
      grep -v '^Example:' "$file"
    else
      cat "$file"
    fi
  done
}

# Read setting ids from stdin, and print the one-line reminder.
# Print nothing if the id "reminder" is not in the list.
print_reminder() {
  ids=$(cat)
  printf '%s\n' "$ids" | grep -qx 'reminder' || return 0
  line='Reminder of the reply rules:'
  for id in $ids; do
    file="$CATALOG/reminder/$id.txt"
    [ -f "$file" ] || continue
    line="$line $(cat "$file")"
  done
  printf '%s\n' "$line"
}
