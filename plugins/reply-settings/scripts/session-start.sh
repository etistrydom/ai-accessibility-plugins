#!/bin/sh
# SessionStart hook: print the reply rules. Claude Code adds the text to the session.
. "$(dirname "$0")/lib.sh"
selected_ids "$(list_file)" | print_instructions 2>/dev/null
exit 0
