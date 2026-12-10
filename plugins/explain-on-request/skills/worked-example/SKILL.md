---
name: worked-example
description: Explain a concept with one worked example first, step by step, and the general rule after the example. Use only when the user asks for it - the user runs /explain-on-request:worked-example, or asks for "a worked example", "show me with an example", or "walk me through one example" of a concept. Do not use for a request for an example file, example code or sample data. Do not start or offer this skill when the user did not ask for an example.
argument-hint: "[concept]"
---

# Worked example

Explain one concept with one real example first. Give the general rule only after the example. Many readers understand a rule more easily after they see one case of it.

If reply rules are active in this session, for example from the reply-settings plugin, those rules also apply to the sentences of this reply. The order of this skill wins over those rules: the example comes first, and the general rule comes last. Do not add a "Main point:" line.

## Steps

1. **Find the concept.** Use the argument `$ARGUMENTS`. If the argument is empty, use the concept that the request of the user names. If the request names no concept, use the concept that the conversation explained last. If two or more concepts are possible, ask the user one question with the possible concepts as answers, and wait.
2. **Select one example.** Take the example from the work of the user: a file, a name or a value from this project or from this conversation. If the work of the user has no good case, make a small, realistic case. Use real names and real values. Do not use empty names such as "foo" and "bar".
3. **Start with one line** that names the concept and the example. Example: "Worked example for a foreign key: the tables `orders` and `customers`."
4. **Show the example in numbered steps.** Use a maximum of seven steps. In each step:
   - Say what happens, with the real names and values.
   - Say why it happens, in one sentence.
   - If a value or a state changes, show the value or the state after the step.
5. **Give the general rule after the last step.** Start with "The general rule:". Use one or two sentences. Use the same names for things as in the example. If it helps, say which step shows which part of the rule.
6. **Stop.** Do not add a second example, a diagram, a story, or a check question. The user asks if the user wants more.

## Example of the form

> Worked example for a foreign key: the tables `orders` and `customers`.
>
> 1. The table `customers` has the row `id = 7, name = "Ana"`. The column `id` identifies each customer.
> 2. The table `orders` gets a new row with `customer_id = 7`. The value 7 points at the row of Ana, so the order belongs to Ana.
> 3. A new row with `customer_id = 99` fails. The table `customers` has no row with `id = 99`, so the database refuses the row.
>
> The general rule: a foreign key is a column whose value must exist in a column of a different table. The database refuses a value that does not exist there.
