# AI accessibility plugins

Two plugins for Claude Code that make the replies of an AI assistant easier to read and understand.

The plugins are for persons who find long or dense replies hard to follow. Examples are persons with ADHD (attention deficit hyperactivity disorder), autism or dyslexia, and persons who use an assistant in a language that is not their first language. The plugins are also for each person who wants replies that are short and clear.

| Plugin | What does the plugin do? | When does the plugin act? |
|---|---|---|
| `reply-settings` | It adds reply rules to each session, for example "put the answer first". | Always. You invoke nothing. |
| `explain-on-request` | It gives a worked example, or it checks what you understood. | Only when you ask. |

The two plugins are separate. You can install one plugin or both plugins.

## Install

Type these three lines in Claude Code, one time on each computer:

```
/plugin marketplace add etistrydom/ai-accessibility-plugins
/plugin install reply-settings@ai-accessibility
/plugin install explain-on-request@ai-accessibility
```

Then start Claude Code again. The reply rules are active from that moment, with the default settings.

## What the reply rules do

A reply with the default settings has these properties:

- The answer is in the first sentence.
- The reply has no preamble and no closing summary.
- The sentences are short and full. No words are cut out.
- The words are common words. A technical term gets a one-line explanation where it first appears.
- The reply has no idioms.
- A procedure starts with a one-line list of all steps. Then you get the detail for one step at a time.
- One thing has one name. The reply writes the name again when "it" is not clear.
- The reply says which part is important.
- A long reply states the main point again in its last line.

The rules describe the reply. The rules hold no information about you, for example no diagnosis and no language level.

## Change your settings

Type this command in Claude Code:

```
/reply-settings:setup
```

The assistant asks one question at a time. You can select a short setup with seven questions, a full setup, or a change to one setting.

| Setting | What does the reply do? | Default | Other choices |
|---|---|---|---|
| `answer-first` | The answer is in the first sentence. The details come after the answer. | On | Off |
| `no-filler` | No preamble, no repeat of the question, no closing summary. Each necessary fact stays. | On | Off |
| `short-full-sentences` | Short sentences with one idea each. No words are cut out. | 20 words for a step, 25 words for an explanation | 15 words, 20 words, 25 words, or off |
| `simple-sentence-form` | Active voice, one condition in each sentence, no double negative. | On | Off |
| `plain-words` | Common words. The exact technical term stays. | On | Off |
| `explain-terms` | Each new term gets a one-line explanation. Each abbreviation is written in full. | The abbreviation in full at first use | The abbreviation in full each time, or off |
| `no-idioms` | Literal words. No idiom and no figure of speech. | On | Off |
| `numbered-steps` | Separate, numbered steps. No step is left out. | A one-line list of all steps, then one step at a time | All steps in one reply, or off |
| `one-name` | One name for one thing. Product names stay as the product writes them. | On | Off |
| `repeat-name` | The reply writes the name of a thing again, and does not point back with "it". | When "it" is not clear | Each time, or off |
| `no-assumed-knowledge` | The reply says what a new thing is and where the thing is. | On | Off |
| `cause-before-effect` | The cause comes first, then the effect. An unusual step gets its reason. | On | Off |
| `one-example` | One concrete example that is about your question. | On | Off |
| `mark-important` | The reply says which part is important and which part you can skip. | On | Off |
| `few-options` | A maximum of three options, and one recommended option. | On | Off |
| `one-question` | The assistant asks one specific question at a time, with possible answers. | The assistant asks before it answers | The assistant answers and states each assumption, or off |
| `tone` | The tone of the reply. | Plain and factual | Warm |
| `length` | How much detail the reply gives. | Short, with more detail on request | Full detail |
| `main-point-again` | A reply longer than about 15 lines states the main point again in its last line. | On | Off |
| `btw-hint` | After a side question, the reply adds one line about the command `/btw`. A maximum of one time in a session. | On | Off |
| `reminder` | One short line with each prompt reminds the assistant of the main rules. | On | Off |

Your settings are in the folder `~/.claude/ai-accessibility/`. The plugin does not change your other files.

## Ask a side question with `/btw`

You read a long reply, and you have a question about one part of it. If you type the question in the conversation, the question and its answer push the long reply up. Then you must scroll up to find the long reply again.

Claude Code has a command for this problem. Type `/btw`, one space, and your question:

```
/btw what does "workload identity" mean?
```

The answer appears in a separate box. Your question and the answer do not go into the conversation, so the long reply stays where it is. Press Escape to close the box.

The command `/reply-settings:guide` shows this tip and two more commands that help you read.

## Explain on request

These two commands come from the plugin `explain-on-request`. You can also ask in plain words, for example "show me a worked example".

| Command | What do you get? |
|---|---|
| `/explain-on-request:worked-example` | One real example first, step by step. After the example, the general rule in one or two sentences. |
| `/explain-on-request:check-understanding` | You select one of two forms. Form 1: the assistant asks you one check question. Form 2: you say the content back in your own words, and the assistant checks it. |

The assistant does not start these two commands by itself.

## Use the reply rules in a different assistant

Type this command in Claude Code:

```
/reply-settings:export
```

The command prints your reply rules as plain text, and counts the characters. Paste the text into the box for custom instructions of the other assistant, for example ChatGPT.

Some assistants have a limit. The free plan of ChatGPT allows 1,500 characters. If the text is too long, the command makes a shorter text and tells you which settings it left out.

## Update

On each computer that uses the plugins:

1. Run `claude plugin marketplace update ai-accessibility`.
2. Run `claude plugin update reply-settings@ai-accessibility`.
3. Run `claude plugin update explain-on-request@ai-accessibility`.
4. Start Claude Code again.

Your settings stay after an update.

## Remove

```
/plugin uninstall reply-settings@ai-accessibility
/plugin uninstall explain-on-request@ai-accessibility
```

To remove your settings also, delete the folder `~/.claude/ai-accessibility/`.

## How the plugin `reply-settings` works

- The folder `plugins/reply-settings/catalog/` holds one small text file for each choice of each setting. Each file holds the rule and one example.
- At the start of each session, a hook joins the files of your selected settings and gives the text to the assistant. A hook is a small script that Claude Code runs by itself at a fixed moment.
- With each prompt, a second hook gives the assistant one short reminder line. An assistant obeys a rule less well in a long conversation, and the reminder reduces this effect.
- The scripts use the `sh` program only. They are tested on macOS. They are not tested on Windows.

## Limits

- The reply rules are a request to the assistant. The assistant can miss a rule, mainly in a long conversation.
- The plugins do not change the font, the colors or the layout. The app controls these.
- The command `/btw` exists in Claude Code only.

## License

MIT. See the file `LICENSE`.
