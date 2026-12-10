---
name: export
description: Print the reply rules of the reply-settings plugin as plain text for a different AI assistant, for example ChatGPT or Gemini, with a character count. Use when the user runs /reply-settings:export, or asks to copy, export or reuse the reply rules or reply settings in another assistant or app.
argument-hint: "[character limit]"
allowed-tools: Bash(sh */scripts/export.sh*), Bash(sh */scripts/select.sh*)
---

# Export of the reply rules

Print the reply rules as plain text, so that the user can paste the text into the settings of a different assistant.

The plugin folder is `${CLAUDE_PLUGIN_ROOT}`. If that text shows as a variable and not as a path, the plugin folder is two folders above the base directory of this skill.

## Steps

1. Find the character limit. If the argument `$ARGUMENTS` holds a number, that number is the limit. If not, the limit is 1500. The free plan of ChatGPT allows 1,500 characters in the box "Custom instructions".
2. Run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/export.sh"`. The script prints the text, a line `-----`, and a line `Characters: N`. The script leaves out the settings that work in Claude Code only.
3. If N is not more than the limit, show the text in one code block, show N, and go to step 6.
4. If N is more than the limit, run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/export.sh" short`. This form leaves out the example lines. If the new N is not more than the limit, show that text and N, say that the examples are left out, and go to step 6.
5. If the short form is also too long, make a text with fewer settings:
   - Run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/select.sh" --show` to get the selected ids.
   - Keep the selected ids in this order of priority: `answer-first`, `short-full-sentences-*`, `explain-terms-*`, `repeat-name-*`, `plain-words`, `no-idioms`, `numbered-steps-*`, `one-name`, `no-assumed-knowledge`, `mark-important`, then the other ids.
   - Run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/export.sh" short --ids ID ID ...` with the first ids of that order. Add ids until the next id makes the text longer than the limit.
   - Show the text and N. Under the text, list the settings that are left out, one line each.
6. Tell the user where to paste the text, in one or two lines. For ChatGPT: "Settings", then "Personalization", then "Custom instructions". For a different assistant: the box for custom instructions or for a system prompt.

## Rules

- Show the text exactly as the script prints it. Do not change a word, and do not add a word.
- Put only the lines above the line `-----` in the code block. The line `-----` and the line `Characters: N` are not part of the text.
- Do not add a line about the user, for example a diagnosis or a language level. The text describes replies, and not the user.
