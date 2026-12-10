# Test prompts for the reply-settings plugin

Run each prompt two times: one time with the plugin, and one time with no plugin. Then compare the two replies with the checklist.

With the plugin:

```
claude -p --plugin-dir plugins/reply-settings "PROMPT"
```

With no plugin:

```
claude -p "PROMPT"
```

## The six prompts

1. `Does Python have a built-in way to read a JSON file?`
2. `Explain what a race condition is.`
3. `How do I create an SSH key and add it to GitHub?`
4. `What is the difference between "git merge" and "git rebase"? Which one do I use?`
5. `My script says "permission denied" when I run it. Fix it.`
6. `What is a JWT and how does OAuth use it?`

## The checklist

| Check | Which prompts |
|---|---|
| Is the answer in the first sentence? | All |
| Is each sentence inside the word limit (20 words for a step, 25 words for an explanation)? | All |
| Does each new term have a one-line explanation? | 2, 4, 6 |
| Is each abbreviation written in full at its first use? | 3, 6 |
| Does the procedure start with a one-line list of all steps, and then give the detail for step 1 only? | 3 |
| Does the reply give a maximum of three options and recommend one? | 4 |
| Does the reply ask one specific question, with possible answers, before it answers? | 5 |
| Does the reply have no praise, no preamble and no general offer of more help? | All |
| Does the reply have no idiom? | All |
| Does a reply longer than about 15 lines end with a line that starts with "Main point:"? | All |
