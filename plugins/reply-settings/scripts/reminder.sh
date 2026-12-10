#!/bin/sh
# UserPromptSubmit hook: print the one-line reminder.
# Always exit 0. A different exit code can block the prompt of the person.
. "$(dirname "$0")/lib.sh"
selected_ids "$(list_file)" | print_reminder 2>/dev/null
exit 0
