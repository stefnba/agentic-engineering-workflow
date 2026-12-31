---
name: add-backlog
disable-model-invocation: true
description: "Use when the user types the add-backlog command with one or more ideas or bugs to keep for later, or with the numbers of candidates from a list."
---

# Add to the backlog

Keep the user's idea as a work item, then go back to the work it interrupted.

**Add only what the user typed with the command or pointed to with it, and suggest nothing more.** `1 and 3` points to those lines of the last numbered list of candidates in the conversation. When they gave no idea, or you cannot find the list, ask which one to add.

**Only note the idea.** Investigate, plan and fix nothing, and ask no questions about it: `write-spec` settles the details.

## Process

### 1. Create the work items

**Run the `track-work` skill, and follow its Create row for all the ideas together.** Create one per idea, as the user divided them. When an open work item is the same as an idea, add nothing for that idea.

**Title:** the result the user wants, or for a bug what goes wrong, in one plain line that can be told apart in a list. "Send reminders for late invoices" and "Invoice total is off by a cent", not "Reminders" or "Fix invoice bug".

**Body:** this shape. Leave out a line you have nothing for.

```markdown
<the idea in the user's own words, or the line of the list they pointed to, word for word>

**Why:** <the reason the user gave>

**Context, added by the agent:** <what "this" stands for and where it came up, such as a file, a screen or a command>
```

**Add the flag label that the list shows for an idea**, such as `needs-decision`.

Done when each idea has a new number or the number of the work item that is the same.

### 2. Reply and go on

**Give one line per idea, then go on with the interrupted work.** The content is invented.

```markdown
Added #52, Invoice total is off by a cent. Bug, no priority.
Added #53, Export invoices as PDF. Feature, no priority. Similar: #37, Export invoices as CSV.
Not added: reminders for late invoices are #41 already.
```

Done when every idea has its line.
