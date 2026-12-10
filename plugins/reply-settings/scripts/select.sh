#!/bin/sh
# Save the selected settings of the person, then write the two readable files.
# Usage:
#   select.sh --show          print the list file in use and the selected ids
#   select.sh --reset         remove the list of the person, so the defaults apply
#   select.sh ID [ID ...]     save these ids as the list of the person
# An id is the name of a file in the catalog with no ".md", or the id "reminder".
. "$(dirname "$0")/lib.sh"

case "$1" in
  ''|--show)
    list=$(list_file)
    printf 'Settings list: %s\n' "$list"
    selected_ids "$list"
    exit 0
    ;;
  --reset)
    rm -f "$USER_DIR/selected.txt"
    sh "$SCRIPT_DIR/build.sh"
    exit 0
    ;;
esac

for id in "$@"; do
  case "$id" in
    *[!a-z0-9-]*|header|settings)
      printf 'Not a setting id: %s\n' "$id" >&2
      exit 1
      ;;
  esac
  if [ "$id" != reminder ] && [ ! -f "$CATALOG/$id.md" ]; then
    printf 'No catalog file for the id "%s". Nothing changed.\n' "$id" >&2
    exit 1
  fi
done

mkdir -p "$USER_DIR" || exit 1
{
  printf '%s\n' '# The selected settings of the reply-settings plugin. One id on each line.'
  printf '%s\n' '# Change this list with the command /reply-settings:setup.'
  for id in "$@"; do
    printf '%s\n' "$id"
  done
} > "$USER_DIR/selected.txt"
sh "$SCRIPT_DIR/build.sh"
exit 0
