---
name: setup
description: Change the reply settings of the reply-settings plugin with a short interview, one question at a time. Use when the user runs /reply-settings:setup, or asks to set up, change, turn on, turn off or reset the reply rules, for example the tone, the sentence length, or how often a reply repeats a name.
argument-hint: "[short | full | reset | <setting name>]"
allowed-tools: Read, AskUserQuestion, Bash(sh */scripts/select.sh*)
---

# Setup of the reply settings

Help the user select the reply settings. Ask one question at a time. Then save the selection with the script `select.sh`.

The plugin folder is `${CLAUDE_PLUGIN_ROOT}`. If that text shows as a variable and not as a path, the plugin folder is two folders above the base directory of this skill.

## Rules for the interview

- Ask one question in each message. Use the AskUserQuestion tool if the tool is available. If not, write the question with numbered answers, and wait.
- The AskUserQuestion tool accepts a maximum of four answers. If a setting has more than four answers, write the question with numbered answers, and wait.
- Use the words of `settings.md` for the question and for each answer. Give the example of each answer if `settings.md` has one.
- Put the current value first, and mark it "(current)".
- Do not ask why the user wants a setting. Do not ask about a diagnosis, a condition, or a language level. The settings describe replies, and not the user.
- Do not write to the settings folder directly. The script `select.sh` writes the files.

## Steps

1. Read the file `${CLAUDE_PLUGIN_ROOT}/catalog/settings.md`. This file lists each setting, its question, its choices, and the id of each choice.
2. Run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/select.sh" --show`. The first line of the output names the list file. The other lines are the ids that are selected now. A setting with no selected id is off.
3. Find the mode from the argument `$ARGUMENTS`. If the argument is empty, ask the user which mode they want:
   - **Short setup**: the seven settings that have more than one choice (`short-full-sentences`, `explain-terms`, `numbered-steps`, `repeat-name`, `one-question`, `tone`, `length`). The other settings keep their current value.
   - **Full setup**: all settings, in the order of `settings.md`.
   - **One setting**: ask which setting, then ask only that question.
   - **Reset**: run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/select.sh" --reset`, tell the user that the default settings apply again, and go to step 6.
4. Ask the questions of the mode, one at a time. For a setting with "On" and "Off" only, the answers are "On" and "Off".
5. Save the result. Run `select.sh` one time with the full list of selected ids, in the order of `settings.md`. Include the ids of the settings that did not change. Include the id `reminder` if the reminder is on. Example:

   ```
   sh "${CLAUDE_PLUGIN_ROOT}/scripts/select.sh" answer-first no-filler short-full-sentences-20-25 tone-plain reminder
   ```

   If the script prints an error, show the error to the user and stop. Do not do steps 6 and 7.
6. Tell the user the result in a few short lines:
   - Which settings changed, with the old value and the new value.
   - The full reply rules are active in the next session. To start a new session now, the user types `/clear` or starts Claude Code again. The one-line reminder changes with the next prompt.
   - The file `instructions.md` holds the full text of the reply rules. Give the full path of that file from the line `Wrote:` in the output of the script.
7. Show the text of the file `${CLAUDE_PLUGIN_ROOT}/skills/guide/guide.md` as the last part of the reply. Do not show the guide after "One setting".
