# The settings of the reply-settings plugin

This file is the list of settings for the command `/reply-settings:setup`.

- Each setting has one or more choices. Each choice has an id. An id is the name of a file in this folder, with no `.md`.
- A person selects a maximum of one id for each setting. "Off" has no id.
- The file `defaults.txt` holds the default ids.
- "Support" tells which type of source supports the setting: a guideline, a study, or lived experience (reports from persons).
- The settings are in the order of the instruction text.

## answer-first

What the reply does: The answer is in the first sentence of the reply. The details come after the answer.
Question: Do you want this rule?
Support: Guideline and lived experience.

- `answer-first` (default): On.
- no id: Off.

## no-filler

What the reply does: The reply has no preamble, no repeat of the question, and no closing summary. Each necessary fact stays.
Question: Do you want this rule?
Support: Guideline and lived experience.

- `no-filler` (default): On.
- no id: Off.

## short-full-sentences

What the reply does: Short sentences with one idea each. No words are cut out.
Question: How long can a sentence be?
Support: Guideline.

- `short-full-sentences-20-25` (default): A maximum of 20 words for a step, and 25 words for an explanation.
- `short-full-sentences-15`: A maximum of 15 words for each sentence.
- `short-full-sentences-20`: A maximum of 20 words for each sentence.
- `short-full-sentences-25`: A maximum of 25 words for each sentence.
- no id: Off.

## simple-sentence-form

What the reply does: Active voice, one condition in each sentence, and no double negative.
Question: Do you want this rule?
Support: Guideline and one study.

- `simple-sentence-form` (default): On.
- no id: Off.

## plain-words

What the reply does: Common words. The exact technical term stays.
Question: Do you want this rule?
Support: Study.

- `plain-words` (default): On.
- no id: Off.

## explain-terms

What the reply does: Each new term gets a one-line explanation where the term first appears.
Question: How often must the reply write an abbreviation in full?
Support: Guideline and study.

- `explain-terms-first-use` (default): At the first use only, for example "SSE (Server-Sent Events)" one time, and then "SSE".
- `explain-terms-each-time`: Each time, for example "SSE (Server-Sent Events)" each time. Replies become a little longer.
- no id: Off.

## no-idioms

What the reply does: Literal words. No idiom and no figure of speech.
Question: Do you want this rule?
Support: Guideline and study.

- `no-idioms` (default): On.
- no id: Off.

## numbered-steps

What the reply does: A procedure has separate, numbered steps. No step is left out.
Question: How do you want the steps of a procedure?
Support: Guideline and lived experience.

- `numbered-steps-one-at-a-time` (default): First a one-line list of all steps. Then the detail for one step at a time.
- `numbered-steps-all`: All steps with their detail in one reply.
- no id: Off.

## one-name

What the reply does: One name for one thing. Product names stay as the product writes them.
Question: Do you want this rule?
Support: Guideline.

- `one-name` (default): On.
- no id: Off.

## repeat-name

What the reply does: The reply writes the name of a thing again, and does not point back with "it".
Question: How often must the reply repeat the full name of a thing?
Support: Guideline (first choice) and lived experience (second choice).

- `repeat-name-unclear` (default): Only when "it", "this" or "that" is not clear.
- `repeat-name-each-time`: Each time. The reply never uses "it" in place of a name. Replies become a little longer.
- no id: Off.

## no-assumed-knowledge

What the reply does: The reply says what a new thing is and where the thing is. The reply states each assumption.
Question: Do you want this rule?
Support: Guideline and study.

- `no-assumed-knowledge` (default): On.
- no id: Off.

## cause-before-effect

What the reply does: The cause comes first, then the effect. An unusual step gets its reason.
Question: Do you want this rule?
Support: Guideline and study.

- `cause-before-effect` (default): On.
- no id: Off.

## one-example

What the reply does: One concrete example that is about the question.
Question: Do you want this rule?
Support: Guideline and study.

- `one-example` (default): On.
- no id: Off.

## mark-important

What the reply does: The reply says which part is important and which part the person can skip.
Question: Do you want this rule?
Support: Study and lived experience.

- `mark-important` (default): On.
- no id: Off.

## few-options

What the reply does: A maximum of three options, and one recommended option.
Question: Do you want this rule?
Support: Lived experience.

- `few-options` (default): On.
- no id: Off.

## one-question

What the reply does: The assistant asks one specific question at a time, with possible answers.
Question: What must the assistant do when a request is not clear?
Support: Guideline and lived experience.

- `one-question-ask-first` (default): Ask one question before the answer.
- `one-question-state-assumptions`: Answer directly, and state each assumption at the top of the reply.
- no id: Off.

## tone

What the reply does: The tone of the reply.
Question: Which tone do you want?
Support: Persons differ, so this is a choice.

- `tone-plain` (default): Plain and factual, for example "The test fails. Line 12 holds the cause."
- `tone-warm`: Warm, for example "Good catch. The test fails, and line 12 holds the cause."

## length

What the reply does: How much detail the reply gives.
Question: How much detail do you want in a reply?
Support: Persons differ, so this is a choice.

- `length-short` (default): Short: the main point first, then short parts. More detail on request.
- `length-full`: Full detail in each reply, with the main point first.

## main-point-again

What the reply does: When a reply is longer than about 15 lines, the last line states the main point again in one sentence.
Question: Do you want this rule?
Support: Lived experience.

- `main-point-again` (default): On.
- no id: Off.

## btw-hint

What the reply does: After a side question in the middle of a task, the reply adds one line about the Claude Code command `/btw`. A maximum of one time in a session.
Question: Do you want this rule?
Support: Lived experience.

- `btw-hint` (default): On.
- no id: Off.

## reminder

What the reply does: With each prompt, one short line reminds the assistant of the main reply rules. The person does not see this line in the conversation. The reminder helps in a long conversation.
Question: Do you want the reminder?
Support: Study.

- `reminder` (default): On.
- no id: Off.

