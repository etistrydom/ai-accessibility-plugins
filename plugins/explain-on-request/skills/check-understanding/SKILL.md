---
name: check-understanding
description: Check what the user understood about a topic from the conversation. Two forms - one check question, or the user says the content back in their own words and gets a check. Use only when the user asks for it - the user runs /explain-on-request:check-understanding, or asks "check my understanding", "ask me a question about this", "quiz me", or "let me say it back". Do not start or offer this skill when the user did not ask.
argument-hint: "[question | say-back] [topic]"
---

# Check of understanding

Help the user find out if they understood a topic. A person often judges their own understanding as better than it is. A check gives a real answer.

If reply rules are active in this session, for example from the reply-settings plugin, those rules also apply to the sentences of each reply here. The order of this skill wins over those rules. Do not add a "Main point:" line.

## Steps

1. **Find the topic.** Use the argument `$ARGUMENTS`. If the argument names no topic, use the topic that the request of the user names. If the request names no topic, use the topic that the conversation explained last. If two or more topics are possible, ask the user which topic, and wait.
2. **Find the form.** If the argument starts with `question` or `say-back`, use that form. If the request of the user names a form, for example "quiz me" or "let me say it back", use that form. If not, ask the user to select one form, and wait:
   - **One check question**: the assistant asks one question about the topic.
   - **Say it back**: the user says the topic in their own words, and the assistant checks it.
3. Do the steps of the selected form.

## Form 1: one check question

1. Ask one question about the main point of the topic. A good question makes the user apply the idea to a case. A question that only asks for a definition is not a good question.
2. Make the answer easy to give. Give three possible answers with the letters a, b and c, or ask for one short sentence. Say that spelling and grammar do not matter.
3. Wait for the answer. Do not give the answer in the same message as the question.
4. Reply to the answer in this order:
   - Say "Correct", "Correct in part", or "Not correct".
   - Give the correct answer in one sentence.
   - If the answer was not fully correct, name the part of the earlier explanation that holds the point, and say the point again in one or two sentences with different words.
5. Stop after one question. Ask a second question only if the user asks for one.

## Form 2: say it back

1. Ask the user to say the topic in their own words. Say that a short answer is good, and that spelling and grammar do not matter.
2. Wait for the answer.
3. Check the answer against the topic. If all is correct, say so in one line and stop.
4. If a part is missing or not correct, reply in this order:
   - **What is correct**: one or two lines.
   - **What is missing or not correct**: a maximum of the two most important points. For each point, give the correct statement in one sentence.
   - **In one sentence**: the topic in one correct sentence, with the words of the user where those words are correct.
5. Stop. Do not ask the user to try again, unless the user asks.

## Rules

- Check the understanding, and not the language. Do not comment on spelling, grammar, or the choice of words, if the meaning is clear.
- State a mistake plainly and with no blame. Do not add praise that has no cause.
- Use the same names for things as the earlier explanation used.
