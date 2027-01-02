---
name: write-design
description: Use when the user asks how something should be structured before it is built, such as "how should we structure this app" or "what should our API look like", also when no work item exists for it, or says "write a design" or "continue the design", or when another skill asks for a design. Not for trying out variants by eye or by hand (`prototype`), recording a choice already settled (`record-decision`), or describing code that exists (`write-architecture`).
---

# Write a design

The structure choices of a work item are settled with the user, one at a time and each with an example, in `design.md`. Nothing gets built here.

## Path conventions

- `references/` and `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`, and at the work item's worktree root once you have one.
- `design.md` and `request.md` sit beside the spec draft in that worktree, at the path `docs/workflow/git.md` gives in its `Spec draft` line.
- A path written into a subagent's brief is absolute.

## Guardrails

**Keep your context for the choices and the talk with the user: leave the trials, the research reports and the lookups of common practice to subagents.** Start each one fresh, never as a fork or copy of this conversation, on the Interview and shape row of `docs/workflow/models.md`.

**Only the user settles a choice or changes a settled one.** When something speaks against a settled choice, show it to them and ask.

**Keep `design.md` and the spec draft apart.** `design.md` holds structure, such as "every error body has the fields `code` and `message`". What a user or a caller observes in a given case, such as "an unknown month answers 404", is a criterion under its story in the draft.

**Commit each change to `design.md` when you make it, also before the user has answered,** together with what changed in the spec draft and `request.md`, so that a new session can go on from the files alone. Use `git add -f -- <files>` and `git commit -m "<message>" -- <files>` in the worktree, and follow `docs/conventions/git.md` for the message when it exists.

## Process

### 1. Find the work item

**Write a design only while the `write-spec` skill runs in this session,** because that skill makes the worktree and settles the stories first. Otherwise the user types its command, which you name the way this harness has them type one:

- **The question or the design belongs to a work item:** they type it with its number and say that they want the design, which counts as a yes to one.
- **The work item is published,** which a `## Review` section at the end of its issue shows: answer in chat as below. `implement` changes its design.
- **There is no work item:** first answer the question in chat with an example, an alternative and your recommendation, drawn from the code and the project docs that the `find-area` skill leads to. Write no file, and offer no spec or decision record in place of the answer. Then ask what they want to build with it first, and tell them to type the command with that idea in this session, so that `request.md` keeps their answers.

Done when `write-spec` is running, or the user has the answer and the command.

### 2. List the choices

**Read what this session has not read yet, also when you resume a design:** the spec draft, `request.md`, the project docs, the code the stories touch, and `templates/design.md`, which shows how an open and a settled choice are written. Your recommendations rest on these, and `design.md` alone does not hold them.

**Of a research report, read only the "Answer" section yourself.** Give one subagent the paths of the reports and every question the open choices leave. Ask for short answers, each with its file and line, any code word for word, and for what it did not find.

**When `design.md` exists, tell the user which choices are settled and which are open.** Otherwise copy the template to it.

**Give each choice the stories need, and that `design.md` lacks, its block.** A choice is about structure, folders, names, the shape of an API or a screen pattern that several screens share. Leave out what the code, a convention or a decision record already answers.

**Take over each structure choice the user has settled already, as settled and with its reason.** They stand in `request.md` and in the draft's Constraints. Move each out of Constraints, so that it stands in one place, but leave the branch and link of a prototype there, because the build looks for them in Constraints.

**Cover the features that `PROJECT.md` plans or the user named, and no others.** What is expensive to change later for one of them is a choice now, with that feature as a reason. What can wait is a line in "Later answers" of `request.md`, "Agent: for later work, <what>, needed by <feature>", from which `write-spec` asks the user about the backlog.

**Before you write the options of the open choices, find out how others solve them.** Have one subagent look it up for all of them at once: what the official docs recommend for the version this repository uses, the published convention, and how a few widely used repositories do it. Ask for links, and for where these sources disagree. Leave out a choice that only this product has, and one that a research report answers.

**When a choice has a common form, make it one of the options,** and name it with its links in the choice's "Common form" line.

Done when `design.md` holds every choice, each open one with its "Common form" line, and the user has seen the list.

### 3. Settle the choices

**Put one choice to the user per message, with its options as they stand in `design.md`, and wait for the answer.** They see an example, at least one alternative, and what you recommend and why. One option is the smallest: change nothing, or reuse what is there. Another is the common form, when there is one and it is not the smallest too. Recommend one of these two, and name what fails or is missing here with the other. Recommend a third only when you can name that for both.

**Before you show an option, take out each new function, type, file and package that no story or planned feature needs.** Say in a few words what each remaining one is for.

**Before you recommend, try each claim that could change the choice and that you cannot be sure of,** such as whether a login works through the dev proxy. The claims behind choices settled before the design count too. Give one subagent every untried claim you can name that rests on no other open choice, each with the number of its choice, and the paths of the worktree root, `design.md` and `references/trial.md`, which it follows. Write its results under the "Trials" of their choices, with what it could not run.

**When the user has to see or use the versions to choose, offer the `prototype` skill and wait.**

**After each answer, `design.md` shows what the user decided:** the choice with its reason and example in place of the options, and each option that lost under "Refused" with the reason. "You choose" settles your recommendation, as `settled (not confirmed by the user)`.

**The user can add an option at any time, also to a settled choice.** That choice is open again, with its current answer as one option. Name the settled choices that depend on it, and once it is settled, open each that no longer holds.

**When an answer settles a term or meets the bar of `record-decision`, run `update-glossary` or `record-decision` from inside the worktree,** and commit their files apart from `.work/`.

**When no choice is open, read `design.md` as a whole, and make its examples agree with each other and with every settled choice.** Then write "How it fits together", show it to the user, and go back to `write-spec`.

Done when no choice reads `Status: open`, no template comment or unfilled slot is left, and everything is committed.
